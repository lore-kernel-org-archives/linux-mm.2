Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB680606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YOSzoiYG
Received: by kanga.kvack.org (Postfix)
	id 912A96B05B8; Fri,  4 Dec 2026 04:29:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C2CE6B05B9; Fri,  4 Dec 2026 04:29:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D8786B05BA; Fri,  4 Dec 2026 04:29:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 594E46B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:29:35 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AFF281C35EC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:29:34 +0000 (UTC)
X-FDA: 85505777868.27.DB06647
Received: from mta0.migadu.com (out-6.mta0.migadu.com [91.218.175.6])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6E80BC0002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:29:32 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YOSzoiYG;
	spf=pass (imf28.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.6 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796376573;
	b=ih/L3mzLBHkbingUIvdlBKdfgcGqjTIt90Hn/ScC+HIvJySEgnvP6uIYe1ELgUkZz3jWR2
	BTaSz4OG5U4Ve7WRlBserFrgciWPN3tcLqbZcnrC8xy9N4YdXJoAfL0GKmM29dk8NLieXJ
	HZY32o5S5A6mM43kNu/p5RoF7qb5rko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796376573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r5z5P/CTRWXpOKCBDRnShdE/0+v5EBkdrNfWiiz3cLQ=;
	b=SfRT0vs6T9KJkIgSOumAp5Md7xyYxO5isjvxd87/o4JWTy5sPiyrGqSilLOdyqfnhcLpd+
	89jnnnzlcs0tPgaHRNDH0lXuRKRbRgORrlT1zMJqze8oKNEr/0D/Ule/36xtE5eArVRsyX
	z5VZ1h5HjZPMFA8I4T8HWmM2NTg4TLk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YOSzoiYG;
	spf=pass (imf28.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.6 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=SaWhl+jpjEgxc8RpnMdlxmPsLQeZPoxqXWXK/l1ZAsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796376570; v=1; x=1796981370;
 b=YOSzoiYGYo5nG/UejqA8bqpfxK8oxpABAQ92TRhVayjFD+X0w1pEsAmE+TBjrmr85Wk+zl39
 Ty35qXzFgS6qZhVauMPBrFEuFh9V9lfsroKumtVNHr/BmfjIWUJ6viyNFKQxfYHzN6Q60rvhSCp
 6zFrndf8merbvGt6+NxPvReY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5be76bb6f357da8d;
	Fri, 04 Dec 2026 09:29:30 +0000
X-Mizu-Trace-ID: 5be76bb6f357da8d
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 5/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Fri,  4 Dec 2026 17:29:21 +0800
Message-ID: <20261204092921.65760-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-6-songmuchun@bytedance.com>
References: <20261201115651.3400202-6-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qxwyzsf8axq6ags7muxua7sgaccg9pt3
X-Rspam-User:
X-Rspamd-Queue-Id: 6E80BC0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796376572-168967
X-HE-Meta: U2FsdGVkX1834RLdlQxyX97q6ypWoLwRj/gFAWzj29MDwk2fd4H4xFMQJRmnGzMqtDiFTmW6CzZtXp0LgR+7YpllBzZL6BxilkVK/L6FO9kp7rwAIY2f3iFyV0bVOGP57JbjMmR/q89/QHYEzgl/13A6nCZZlEugHYh3eKzXzULlixRRyIH+87flGvdy1H6G/yhBaAqum5die+1mR5fRKURa1unqq49nSBQbKBznYCjLKLpZnrzYaDCGTtR+HmIPmOuRxVec653Ra/Px0adEOlsppFUNHnPDnT6mImKagQ+BaVFsuyxhPip/QSIy4X+phHX4kH+PZ6A138/qR4eByo/ZGuUrNBaOLoTwg4PJY0HdRe89xTmfzDTzeJt4axE0+cK3VPfBLYXC9DYsFBfzbzARHCryuDgjk7NnrAKvFk8L0gqJfGvi5r9bDA1LCS6RO87/Gj5RFDpJXUU0XGT6AbQKKGyJyFU3LtQeSso7ciJ6bWrEYuktvZtwz+16PvMqtR/bhb0YWgb40HCJTk1X32gBD17FAVn/LauEssMiZE1jtD39LLLM7ImcUsCWuntBd/sQCP1yVLORqHn7vJ+v5CVe621sgO6Q7kK1bajO9Xhu+abQ98wkEI20iN2c4wCNqaSUdoXY4M4ZXJUnsVJm7vwlY9Iciu8djZQfNT+f5Rm3aYsEJw/AlP/+kaAAXGN1di32vqdLP4+71JpiODiyA06wyduryJl2R52jdSR+NzmpNRrZsWX16S7VM1IGA5wZ9rUrQvhs1zrAzj7vEe1sJxIX41LDdgxNgndRRxfftnUSw/Bm5ymhfFAFu4UcuYZ2XdhGYe0gWCBnPidNWJII1w19gSaad2h4ecnlwqLNlVb/MDJBKk820AhfCb+jp3NrdgqE3fTArxTWdgP/UDQeCNH98elaytHTrlK4JMSKX3SYDqXVqWckRDkWoJTr992kwE0958/mPxbQhw5yxe3
 11Y+FUQV
 LqMxICc1EdWawh/9QBG74PhvEwsDbKWxnWeJTd6USC7f06T1snlqLPizTUeYxVjEGSa133XhzhH+NcpFkw8bTgN8Bh0kZP3p/GszIQkJwjLJ732sNlOpe8pPEMJuZVfc9EGnHm8D2lfsli/hxAjMzA9Kz0wcQVrn1CZ4ENql2d5vGaNRm5b64xtX38DOXCRPhOt3BW8QhNqjbHHpILPwnM3MCnJVocEGbjPQZtGAnUau+KdWejEL8JTpO7vPObawvJsUIrAticgrZ5MrUWozpN/vZ7GVuuczkZYIxs/Sh/4Z01Ft35Px/Um0/dajhOsAlYabMrvs8QVrlaUIeOwCcS6FrY4rQN2aMeKGg6xnX3O1WLNUx8zHOBt4hB6bnaR9HRFTwt9PnLb5boF3fMS0VElMp9xV/3yUv/HYoJRgMtV8HuTfFcIqpnFJevj9ESZidFlCVNfomSdhlDL3XswaqxkXavPVK3AiUFO3k5NZODN5C/FpDVc2q6ZaM+nH0Liep39SOAnlEoQhO9A8bYHQEpQHzsDg22CyesudsUZ3FT80gu5icES/TQVTEPG6DEo5nqTxvcpupyO9HdypK0OI5lC/pqSu4zHzMfhZgM8JySzVNdSd7oI3JWLQr/fZb1HlM3Yq/I99DcyCZ2SfoV4EGSzpc1Vd2mG2zP5A5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:49PM +0800, Muchun Song wrote:
>PowerPC radix vmemmap population can reuse an existing PMD mapping for
>a device DAX range marked HVO-enabled. The reused mapping is ordinary:
>its tail struct pages are not remapped to the shared tail page.
>
>Leaving the section marked HVO-enabled makes memmap_init_zone_device()
>treat the range as optimized and skip initializing real tail struct pages
>that remain in use. This first triggers a zone mismatch warning, then
>faults while initializing the pageblock flags:
>
>  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
>  Call Trace:
>    memmap_init_zone_device+0x164/0x430
>    memremap_pages+0x43c/0x93c
>    devm_memremap_pages+0x3c/0xa4
>    dev_dax_probe+0x264/0x3d0
>    dax_bus_probe+0x140/0x1c8
>
>  BUG: Kernel NULL pointer dereference on read at 0x00001400
>    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
>    memmap_init_zone_device+0x358/0x430
>
>Without these diagnostics, the uninitialized metadata remains latent until
>userspace accesses the device DAX range and triggers a later panic.
>
>Mark the section non-HVO when reusing a PMD mapping so its state matches
>the actual vmemmap layout and core ZONE_DEVICE code initializes all real
>struct pages.
>
>The Fixes target predates the section-based vmemmap optimization
>infrastructure, so this patch cannot be applied directly to some older
>kernels. Older kernels instead need to pass the vmemmap bounds to a
>range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
>a PMD leaf overlaps the range. This reuses the existing mapping normally
>and makes core ZONE_DEVICE code initialize all real tail entries.
>
>Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
>Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Reported-by: Pavithra <pavrampu@linux.ibm.com>
>Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
>Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
>Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>---

Good catch1

Reviewed-by: Lance Yang <lance.yang@linux.dev>

