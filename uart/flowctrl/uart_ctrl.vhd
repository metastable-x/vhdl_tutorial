library ieee;
use ieee.std_logic_1164.all;
use work.ascii_pkg.all;
use work.msg_pkg.all;

entity uart_ctrl is
    generic (
        FLOWCTRL : string := "NONE"
    );
    port (
        clk      : in  std_logic;
        rst      : in  std_logic;

        send_stb : in  std_logic;
        flow_stb : in  std_logic;

        rx_in   : in  std_logic_vector(7 downto 0);
        rx_stb  : in  std_logic;

        tx_sel  : in  integer range 0 to NUM_MSGS-1;
        tx_busy : in  std_logic;
        tx_out  : out std_logic_vector(7 downto 0);
        tx_stb  : out std_logic
    );
end entity;

architecture rtl of uart_ctrl is
    -- Constants --
    constant FIFO_DEPTH : integer := 1024;

    constant XON  : std_logic_vector(7 downto 0) := X"11";
    constant XOFF : std_logic_vector(7 downto 0) := X"13";

    -- Controller Signals --
    type ctrl_state_t is (idle, shift, busy);
    signal ctrl_state : ctrl_state_t := idle;
    
    signal msg_pend   : std_logic := '0';  
    signal flow_stb_i : std_logic := '0';

    signal tx_local   : std_logic_vector(7 downto 0) := XON;
    signal tx_remote  : std_logic_vector(7 downto 0) := XON;

    signal tx_allowed : boolean := true;

    signal tx_flow    : std_logic := '0';
    signal tx_ptr     : integer   := ptr_max(0);

    signal tx_busy_i  : std_logic := '0';
    signal tx_sel_i   : integer range 0 to NUM_MSGS-1;

    signal rx_hold_valid : std_logic;
    signal rx_hold       : std_logic_vector(7 downto 0) := (others => '0');

    -- FIFO Signals --
    signal full      : std_logic;
    signal empty     : std_logic;
    signal wr_stb    : std_logic := '0';
    signal rd_stb    : std_logic;

    signal rd_pop    : std_logic := '0';

    signal wr_data   : std_logic_vector(7 downto 0) := (others => '0');
    signal rd_data   : std_logic_vector(7 downto 0);

begin

    tx_allowed <= (FLOWCTRL = "NONE") or ((FLOWCTRL = "XON_XOFF") and (tx_local = XON) and not ((rx_stb = '1') and (rx_in = XOFF)));

    process (clk) is
    begin
        if rising_edge(clk) then
            if (rst = '1') then
                if (FLOWCTRL = "XON_XOFF") then
                    tx_remote <= XON;
                    tx_local  <= XON;
                else 
                    tx_remote <= (others => '0');
                    tx_local  <= (others => '0');
                end if;

                tx_sel_i      <= 0;
                tx_busy_i     <= '0';
                tx_flow       <= '0';
                tx_stb        <= '0';
                tx_ptr        <= ptr_max(0);
                tx_out        <= (others => '0');

                wr_stb        <= '0';
                rd_pop        <= '0';
                flow_stb_i    <= '0';
                rx_hold       <= (others => '0');
                rx_hold_valid <= '0';

                msg_pend      <= '0';
                ctrl_state    <= idle;
            else
                wr_stb     <= '0';
                tx_stb     <= '0';
                tx_busy_i  <= tx_busy;
                flow_stb_i <= flow_stb;

                if (FLOWCTRL = "XON_XOFF") then 
                    if (flow_stb = '1') and (flow_stb_i = '0') then 
                        if (tx_remote = XON) then 
                            tx_remote <= XOFF;
                            tx_flow   <= '1';
                        else
                            tx_remote <= XON;
                            tx_flow   <= '1';
                        end if;
                    end if;
                else 
                    tx_remote <= (others => '0');
                    tx_local  <= (others => '0');
                end if;

                if (send_stb = '1') and (msg_pend = '0') then
                    tx_sel_i <= tx_sel;
                    tx_ptr   <= ptr_max(tx_sel);
                    msg_pend <= '1';
                end if;

                if (empty = '0') and (rx_hold_valid = '0') and (rd_stb = '0') and (rd_pop = '0') then
                    rd_pop <= '1';
                else
                    rd_pop <= '0';
                end if; 

                if (rd_stb = '1') then
                    rx_hold       <= rd_data;
                    rx_hold_valid <= '1';
                end if;

                if (rx_stb = '1') then 
                    if ((rx_in = XON) or (rx_in = XOFF)) and (FLOWCTRL = "XON_XOFF") then
                        tx_local <= rx_in;
                    elsif (full = '0') then
                        wr_data <= rx_in;
                        wr_stb  <= '1';
                    end if;
                end if;

                case ctrl_state is
                    when idle =>
                        if (tx_busy = '0') then 
                            if (tx_flow = '1') and (FLOWCTRL = "XON_XOFF") then 
                                tx_out     <= tx_remote;
                                tx_stb     <= '1';
                                tx_flow    <= '0';
                                ctrl_state <= busy;
                            elsif (msg_pend = '1') then
                                if (tx_allowed = true) then
                                    tx_out     <= get_msg(tx_sel_i, tx_ptr);
                                    tx_stb     <= '1';
                                    ctrl_state <= shift;
                                end if;
                            elsif (rx_hold_valid = '1') and (tx_allowed = true) then
                                tx_out        <= rx_hold;
                                tx_stb        <= '1';
                                rx_hold_valid <= '0';
                                ctrl_state    <= busy;
                            end if;
                        end if;

                    when busy | shift =>
                        if (tx_busy = '0') and (tx_busy_i = '1') then
                            if (ctrl_state = shift) then
                                if (tx_ptr = 0) then 
                                    msg_pend <= '0';
                                else
                                    tx_ptr <= tx_ptr - 8;
                                end if;
                            end if;
                            ctrl_state <= idle;
                        end if;
                end case;
            end if;
        end if;
    end process;

    rx_buff : entity work.fifo
    generic map (
        FIFO_DEPTH => FIFO_DEPTH,
        DATA_WIDTH => 8
    )
    port map (
        clk     => clk,
        rst     => rst,
        wr_stb  => wr_stb,
        wr_data => wr_data,
        rd_pop  => rd_pop,
        rd_stb  => rd_stb,
        rd_data => rd_data,
        full    => full,
        empty   => empty
    );

end architecture;
