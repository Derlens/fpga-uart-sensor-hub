RTL = rtl/sync_fifo.v rtl/uart_tx.v rtl/uart_rx.v rtl/uart_peripheral.v
TB = tb/tb_uart_peripheral.v

.PHONY: sim syntax test clean
sim:
	mkdir -p build
	iverilog -g2005-sv -o build/uart_tb $(RTL) $(TB)
	vvp build/uart_tb
syntax:
	python tools/syntax_check.py
test:
	pytest -q
clean:
	rm -rf build .pytest_cache __pycache__
