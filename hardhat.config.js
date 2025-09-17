import "@nomicfoundation/hardhat-ethers";

export default {
    solidity: "0.8.24",
    paths: {
        sources: "./contracts",
        tests: "./test",
        cache: "./cache",
        artifacts: "./artifacts"
    },
    networks: {
        hardhat: {
            type: "edr-simulated",
        }
    }
};
