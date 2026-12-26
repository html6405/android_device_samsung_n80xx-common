# Model-specific, hash-anchored PARAM logo ranges.
case "$(getprop ro.product.model)" in
    GT-N8000|GT-N8010)
        param=/dev/block/mmcblk0p4
        offset=443392
        size=52956
        header_sha=f3e388ff230c6a7861a8b4e6303a4dd62f98cf55dd96af2ed19ece0e57bbdf6f
        target_sha=7a58f55312d29cc6565d8472777587df71eeb8106225073b0f2449e8f5dfd2b5
        ;;
    GT-N8020)
        param=/dev/block/mmcblk0p7
        offset=443392
        size=52956
        header_sha=a46820d9da2092bcf3432af91227299ab8f86b5c9e1a19da69b48649dd52314b
        target_sha=7a58f55312d29cc6565d8472777587df71eeb8106225073b0f2449e8f5dfd2b5
        ;;
    *) fail "unsupported model" ;;
esac
