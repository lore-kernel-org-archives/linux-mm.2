Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C0A4606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORrcvFuz
Received: by kanga.kvack.org (Postfix)
	id C2FAE6B05B3; Thu, 24 Dec 2026 17:29:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE0726B05B4; Thu, 24 Dec 2026 17:29:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA9C76B05B5; Thu, 24 Dec 2026 17:29:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 815516B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:29:47 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BFD9B120AD3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:46 +0000 (UTC)
X-FDA: 85580319972.16.F7C770A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3284E100018
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ORrcvFuz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798151385;
	b=IrcqXezrg9Wv8B4NZEBOHcAIe9iC9+WmIlB8nucSPKpUojP+W/D7HtPHpRYIa/zt4mxox3
	iqe9X8Ma8RigBtD0sxoDoK7ac6Cw/Ealx4AWrBsQatxoZ64DBaZTjlDB8g1kML0ju016O7
	iLII5esnZVoAygN0eSNC0DkH25drGqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798151385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BaW2DwC9Xq3stqHDcGZyjTbvko6MVErpw4gsLkCvlso=;
	b=TjYRjoqRfNwYqqo2Rb0RseaNghXDA2z9YyiPzUnsciplUepBEg8Rm09DfIBnW7IRk2P5Qd
	Ln7LYhKnhcVSgrqg4m9A/86fe3wQDE+t9Iixp3xodN76sgMRxcG8V4bc4gUqi8UWDNNvRL
	3OHyXyF64ssOeXlWFXeyvdFUysgURog=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ORrcvFuz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AA0B44757;
	Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF7B1F000D9;
	Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151384;
	bh=BaW2DwC9Xq3stqHDcGZyjTbvko6MVErpw4gsLkCvlso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ORrcvFuzF/xK+F3oKSGnEAdSB1fTZJWY51kuPnKwZLDHqM+DWWV4XnmYJlQ6Jcb1c
	 UHAKTUDC1sTkZGpU2tVxGvUGiD2/RBTa87VzUoRWJqk/0MNxprguiuIHrqUepXObZn
	 3bQ5svz3tt9k0BaqAxlOQe7jCbHphWG9DFJdP+dXToIgsWkGmwCxlc9IWRNuR81WLa
	 OYKowEJBmewOMwLghjkl5iDlU9kxsGMyGSmesYzwuoleH+aysmwX4Y0z98bt/znSJp
	 dCHi44noIf5MsQ3A6QFAbjPN2GOigcQAT4zYqTwBHSBH2eTsDkMMprT2RM0vppmx1x
	 T9sxSjqcCbmHA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 3/3] of: kexec: remove stale kho properties even without kho support
Date: Thu, 24 Dec 2026 17:29:38 -0500
Message-ID: <20261224222938.811248-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3284E100018
X-Stat-Signature: 9zd3xo5h79aaonpdtywy4hsksx8h4hux
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798151385-812544
X-HE-Meta: U2FsdGVkX1/wewSL1VgtHSM3ZYrEJzSrPtDtw2WREqgiv0qYoJe5P1KvfSykHu5SJNt+go2hDtkXOYqDw7a/Kanuf3F6MjyMsIcNFBgEaJATtlxLu+2vZaDyUnrc9WA0DEtRrzCBQIy+3c9i0Qq7G2m0pucEB3xCzmqj+yChY7JE4Bpa1na/uIa1i2TXlyUAhurh6uBcMEvMalGPm8NiVY9giW+SvLFygBt02sHBB8zImoMU2+WBr/NjPxR9Vjf+sNs0ESgb5cmIG+c6gzzbejPL4UnBxrblaGwu31wU5hefPcvpqw7+HKPFvUJn7m9TJTgwWMwBC3eNujmGrj9fHqTphvsLnfQf/1+Db0B5c56fRzZBiYdFcz/zdlv/kjKIsuDTVHCfyoJfTmxppDgr31L/gAdwitQGvOkpcJRQARzz0Cy/mx4NrtUaxCAeeLtMn18c49WEAqOLZGOaml9Ehcc7NV1eeoS73U7T97UgwuUEnnxrUmxTBWSMF33qiUl3Vpjge6VaO+n6tCQdcGz0NSY6n5/5QOX8AGpCG02oHVUk60fbZHMTcXLRnqSEWdaYS9pZrNDotKvQYHKuY4+ppGKoML4kfpfx4a8KoAUkudLLrYRG9ONXgJk+N2heePI70SBdTCRZ90lvfmJ9muEaK+lulKxsABKOrYcuNtMWQhx8ynqex6PRj+iG3HDzDbeW238LIr/XRUIGUKWVV4c0gdcFT/rZEFg7VqvfLmgE4oClzwuLbKnVWj2sesaX+9RMtSbLyKalmC46VFljqEDAAp/Eb6Qt2xE1yTddaVK1IAtz2ui+jm3sn9zDiiq8V43YkbomBdPbSgB0wuF1p/0utG5dvJw49cqq9ukBgHv81QbO16qmqUUyeMMH09jyCq36iANGJTc9ZR94HVSOASi1uO8ptdO6ZePfS6xZRv82Ae5KRyhbII55e1pTFTvt0vebiuKide9moPSfuVqMH/n
 e4FxxmyI
 f5SobSnZ3uSf/pMtvNUh4i3+Z1Sz/w1xiQcYmIxTvMBI9+mpuHiDltEx/TU6JCH+lGBnSzoysG4cq5Hzy3OYbkEia6HjcbmaZPQORNz8458R2M6bL92EXurVqLSX1qD2+PM9jAFzdabWYYgIjkzFGK1Qq/5VZ9CRfWlVMVviK4eJ7zWY6SvKWXnaMx5G3nwv8OnON9tvn4D5zSvHDpjk3XIugGtAxqt4IeeDMM3uRNBsnQ5/VFw08x29wun6V+98dgrdJyJv34rAWssvtDeWC8AU4vZnxGQ+1CGyzdrFWZOd3Coo97X/+QVK/0/LiZWrOaJNFIAnTSTvqM+D9ZAVrVhVplBxDCZ+YSwmfSpdfWdMjFrZAs/XPKRs1VfT/VQSZz2qqeMXqhREzEZKgcWso4VVdas/HIuphfUsMxEt4qTIXundwFFc0W2ctojkIa88Y70UeZhTXaJdF7el2WBfNTqBR3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
properties in /chosen and can reuse the memory they describe. On the
next kexec it copies its boot FDT, but the code that removes those
properties is compiled out. A third kernel with kho enabled can then
try to revive state at addresses that no longer belong to the handover.

Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
new properties only when the current kernel supplies a handover.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 drivers/of/kexec.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bfd38..2c5e1edc1ed1 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
 static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
 {
 	int ret = 0;
-#ifdef CONFIG_KEXEC_HANDOVER
 	phys_addr_t fdt_mem = 0;
 	phys_addr_t fdt_len = 0;
 	phys_addr_t bootmem_arr = 0;
@@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
-	if (!image->kho.fdt || !image->kho.bootmem)
+	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)
 		return 0;
 
 	fdt_mem = image->kho.fdt;
@@ -288,7 +287,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
 				       bootmem_arr, bootmem_len);
 
-#endif /* CONFIG_KEXEC_HANDOVER */
 	return ret;
 }
 

