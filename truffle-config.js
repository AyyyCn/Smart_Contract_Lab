module.exports = {
    networks: {
        development: {
            host: "127.0.0.1",
            port: 8043,
            network_id: "*",
            from: "0x74607A8982FbA90E08c143ff64F3d7f905726df1",
            gas: 6721975,
            gasPrice: 20000000000
        }
    },
    compilers: {
        solc: {
            version: "0.8.0",
            settings: {
                optimizer: {
                    enabled: true,
                    runs: 200
                }
            }
        }
    }
};

