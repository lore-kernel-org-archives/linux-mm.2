Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF3A2606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZGwaBxG
Received: by kanga.kvack.org (Postfix)
	id 6B76C6B05B3; Thu, 24 Dec 2026 15:28:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68B136B05B4; Thu, 24 Dec 2026 15:28:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52C636B05B5; Thu, 24 Dec 2026 15:28:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 10B7C6B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:51 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 75957120C19
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:50 +0000 (UTC)
X-FDA: 85580015220.23.387DB84
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id C8E4C4000E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:48 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HZGwaBxG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144128;
	b=acqkGOt3dcDkaeePrgOb9IZWLJ7rO+eIBkZkvcz6z/Pee0hgrXOfz+bEgEC9wkQDJsdZkN
	aISid6UqsA0Q1HYiotTlTyWA6BVVuiNHaWpGD/tiv6KhyLgsIY69dQUvuPShKhwdlU8+S5
	ABOGshrACRUs2n52T4Vj0nxIOJvZl08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=120bGFvqxuS8CZnAi7T9tO0Rkp32WTd7Ui/IyyQd1/E=;
	b=F9EizpRu7cPKYvLZLNcLYQAly7o+8Cb4+o32rwQk2YybsZrofHtKGrLlRr2COe3XUjW50G
	jdFSuBRY3PRcZQyjbFZOxvEWWFg5icGJI8H+eQhUJjKC/sjdIAlcDRwlMfpSgI5HGW/7cV
	b32kxKC7kHhfmyNeGfQbjNHnhjRhiL4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HZGwaBxG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B8C26134E;
	Thu, 24 Dec 2026 20:28:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9731F000D9;
	Thu, 24 Dec 2026 20:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144128;
	bh=120bGFvqxuS8CZnAi7T9tO0Rkp32WTd7Ui/IyyQd1/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZGwaBxGjleCRWB3h9CT1o8duGMQVdeD1id1bplSdHhz7pMell2QkK1N9C2mGY94O
	 7Wvj0EX01pPCEv0b5Lt/NryenHfpFbxBrDwgY48yeOGxf7RIvURyZUoQgI4cmKFrAb
	 Japht5CdiQaLg0xOXo9XH6IveqcfZWuyVXzurrbNv0EQpXukhtiTcd0Jei+XaEQe+X
	 P8Mie8nr7n6pUzWwCicPstJv4UHzQq/OAopb/TW28o3KlD08GQQCF+RUpYLpZwqzEF
	 1hBaBRHDtdX5LYSRYgdtbfhcb/0JBxj3elCWd5gOla7B9f6nVuBTkIpQ4Uxb5GEDCW
	 O5JKepQwthpmg==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 3/7] x86/boot: skip huge page arguments without a value
Date: Thu, 24 Dec 2026 15:28:35 -0500
Message-ID: <20261224202839.438231-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eab94c1zk4rp3nshx5ysrbg7s66aq9xt
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C8E4C4000E
X-HE-Tag: 1798144128-556701
X-HE-Meta: U2FsdGVkX1/zTxl4u1cG0i4kGl4DtJVa5ZBmaEIhQ4+PXoUrfzk5j1gT/keLV30lpVw0h2VpVyvFpqPflRnX1vnfuKsmfAfXyklY3CGqbZj0eW67RCoxbmLddftbi4LUEXo7x5un1rBwtl/rFed65O0Mc2rD0ehb88S197D/mdVeECQq8nz46dvr33ceveUJQIOSYGbYNPely01HVnQFLstNRMJkldzOf/IVQMY0+4f7j45VDzDlOhTBLO8qq3GB5OGbgeScmWP3gs6NQ15rJviHs2S59Bmjt9JXnJIXe7YdMC0pYGefofuu0dZQVrQkGQ+gBNtO1JxJkID6T+RHdhRx+AW0cUG64bxWUOdaXI1tihC6iYLywv9ZsK6vd8KH5yHcSAva0se/VBkaT+FBHNKfBPiIx5IcecwSCdmnqJbbgMwdU3s1EG3QGrmgQWMShqBxRvyGQSnq09CTCxa6fosNhavM1HQZvbDHI1P3JsBiu5t4Kewcy4VJWHiUkP3zVwvFFTzi2W+Sat+TCE6mIMa9NhNXERgKERqGigEBclF5AIacXwobWUXXgNX4x5pm+3Pez7Yazz+gYS8YcO+TXWlmfwgONlX3vff8Jx1CfbTiPVQ/Nav5zqCdhlgv3hkobpST6PAo1GZxETWSk16DsaqfGzbj0wJIVcPkAfrJ7kz+31WGuBL8pTpeA8QhO1VRs1XsBX61JG0Pi7aCVS36wAfP80SGaWE5zVzTPwAjss/CnpKSufCJl0yrWrByvx7GHgko3C8NFK3A0MqFA5Ad2H9qxgWDjtv3c25Sv/9oWx/bQX7jWpsfkkeY+RTUKJDa3bCBalhNy08TiSuSGfa+aeomqGWFNQ4ZHsjnVpA6NHJ7PL1AD8rsq5kPPdnm7fSwAEjaLNRkCOgcHBjdbPl+etDxp0myrH+GavNJleuc1Mt6HOd5ivU3cbDKurnbaEImIAaRwSVI+f76/FhwW1u
 hCXQUwqn
 Y7ZW1H5PA+h8k77Bcxet2Lvdq0404wJVrwWMPGQmrtQXkPJEkZ9CbHopS6ZgRibue6ME3xGgOeRfMC+9ozfXUcK2wl6liAiNdD8JPJgXRfob8Rc5SNgkIypYN25rqUCFK2fof8appiWXt7e6wYyH088QeFkHz+Ou1ftP9gj2nYUKsMAm3aGlNmj6o2rHoAZkX2jPJM2arJaVUhvXoOwlp64kcNFw9NsHlVI6+Q5To+UpoJnzP5wi9Ag8IU3TDv+Xk5wA7i+0LvNshRaPnchYl6wMNXoFNIB+E7oZV6N+CiUn9WHitjKT1ZUxpdkPIlfMkexWqBSY1JNX1Fj0vZih5GAJ+oHG+g7CYs7+M+Ob5ZwoCkyAtt4C3K5Y5I3bGcQy1P2APVLRU/auXGHtgFmRtKD4OrU1hu2x60CxQ9V7BRwQ6l4K0kl61ahyEvOKxHAwJS3U6U2J0yDOogQs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bare hugepagesz or a bare hugepages after hugepagesz=1G causes a
NULL pointer dereference in the x86-64 decompressor when KASLR is enabled.

Without an '=' sign, next_arg() sets val to NULL. parse_gb_huge_pages()
passes it to memparse() or boot_kstrtoul(). Since the decompressor can
identity-map address zero, the parser may read unrelated memory as the
option value instead of faulting.

Skip these options as the kernel does and continue scanning for memory
limits.

Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..79294b375d75 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -258,7 +258,7 @@ static void handle_mem_options(void)
 
 		if (!strcmp(param, "memmap")) {
 			mem_avoid_memmap(val);
-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
 			parse_gb_huge_pages(param, val);
 		} else if (!strcmp(param, "mem")) {
 			char *p = val;

