Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA63A606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 21:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt9dfypD
Received: by kanga.kvack.org (Postfix)
	id E15A76B05B2; Mon, 28 Dec 2026 16:06:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC5B56B05B3; Mon, 28 Dec 2026 16:06:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDC456B05B4; Mon, 28 Dec 2026 16:06:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9A2476B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 16:06:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8205D1606F6
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:06:24 +0000 (UTC)
X-FDA: 85594625088.13.F290B66
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5D64A40014
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:06:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nt9dfypD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+peder.bergan.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+peder.bergan.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798491982;
	b=X3NG7RLHGeI8VRPW1JWYLY6Z8J2k6rcSczXGxsoDOV2tAupYA7HJaZbtkp/Z4QE38lWfrc
	Hw6mvUUyRFficSGh6/YY7fXEQoR9kvM3qutlbAP+a8q76+EW9FAJllxCS4CS7lW7D68r9r
	KrVVXibP5Ei5X247xhloEVxXaE1NnfU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798491982;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=64BexmDRk3r3O1gq+ScPRKIEAa48Vdx4ODN2j0IEZiA=;
	b=RJYbx5gYtF1P0TN0LmqTMfriO4e+XKfjcOwY3PD39xzVn4SOzDF+5y8pffOlJTOCIwg6/9
	ezZGMCaJqr4gi1tXbCglQJ+5TZL/C23yIZw8omjaUJwiLGkEM17WLxPt/urMDJKRh5+viG
	Fu1gEHqf2hjeuO1B0/NnP2mK9pdLk9A=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nt9dfypD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+peder.bergan.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+peder.bergan.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA32F61139;
	Mon, 28 Dec 2026 21:06:21 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491981;
	b=F94Ly/r9QLmlR9rwt04LrcBa3U+vHZU2agusmfJrSOJfCsjKxZzW/q2hqt1u87ZZuU6x
	 m+z1ck9rvg9h3YSYq/Xv4H6pLu7U9wHQAsfmqVSad5t+VlILNZx5W6QU2yvW/QzDa4oSX
	 pXkBIibzou5yL9xuyKfiaqGuXncyyTtq1SupS6Uckg8j2cJDw7uHtqUGMZq9XgHo5Zizn
	 mrT3mXKGb4beq6KqFNMZa5YOv2pwKMqTkapdFYntRvJuFdPcos0D+K4dxAjaivbfPlbQ4
	 fCAkb15bkpLkvR0I/UnPDqw3Ka+fNTv0SK9PxQ3tfBuqYtgjfAY2Xkw92ykUhh0SqNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=64BexmDRk3r3O1gq+ScPRKIEAa48Vdx4ODN2j0IEZiA=;
	b=V0B3kJxYPCNaeMxw9sC3fHBUFfQHi3Eg1cqtsLg9hP6pLmbWi6IwnUyOeRdIqzlVtJfx
	 /LjkQidR1ViFQ6wgwvoaMCedW7tL6guX8cRp9AHAAbpscYjxIIqNWDPsUEAFda1NOC1R/
	 OxeO9fCuSUIwacg7c0o4NkwtC59NT4k/d7BzHdFDLZ/6gzlufoauzan0ZBuFDY3NWbCef
	 VoAH0aM8Pm81vbdoGtNprM73xUe9DPQB6pIwxVCl8bcp/UMKvPiz+twbSGOel/dnKwfcd
	 CFn3a15H/2UG3/LTOpUpju1WU3QeGhWhBBwoEto2koMlAY/gdvDziQ5aC3gIDkNLQiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0FB81F000DA;
	Mon, 28 Dec 2026 21:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491981;
	bh=64BexmDRk3r3O1gq+ScPRKIEAa48Vdx4ODN2j0IEZiA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nt9dfypD/TcLKmLWO0Tn19416P5eN8nY7TsaGza6HNbRIGOrEAR1g2rBnf+3lgvOK
	 ellhUSTELlnYz7/PlnRV/kEnk1DnU2EohKrL733HcAqDMWO0wHPdpbIPfxNvGyqGKZ
	 m1K01BH1AxN/jb1tiGX19inrwWsXInjjJwKk7CKqQQw8aRdvmTF3p7lvw7/uTj+oze
	 i5Y8jK0wQtG3cJA7+7nT0bsBbGTLwvrRTfvIX34bYJrKWb0JJ6ipAUBZ6/9sQK0+QF
	 /HQIG+6NLQpmArWQ2K9X1yj0wLjet5I9gTFq0tS+uhchxdAHIB0pAHLsP3q2VCjO+L
	 WqEXo5R/mfAvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C8BB58485;
	Mon, 28 Dec 2026 21:06:20 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:06:13 +0100
Subject: [PATCH v2] mm/readahead: inline the empty batch check in
 read_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-perf-readahead-empty-batch-v2-1-4b5a499f3cf1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAETPMmsC/42OQQ6DIBBFr2JYd1rAqrGr3qNxATgKTVEDlNQY7
 16wF+hmkjf5ef9vxKMz6Mmt2IjDaLyZpwT8VBClxTQimD4x4ZTXjHMGC7oBHIpe6HQA7RJWkCI
 oDSVHSetKNqWiJAkWh4P5HPJH92P/lk9UIRtzQgqPIJ2YlM6vjJc4eLD26MkRbXyY3XoMjCyr/
 toSGTBoaHulVduKvqruoxXmdVazJd2+719w2fQ8+QAAAA==
X-Change-ID: 20261221-perf-readahead-empty-batch-32eb065b73c0
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491980; l=3731;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=3OTzGBVIZ8ORDzdAR2evGh9u50RlQENEChX8Gm9LDGQ=;
 b=Z26tBwth0OhKWdNTT60zHQUs/56GJv5o26lj8tm46XtvruSvkXu3239VjMygxRr6DYADT7Djh
 A4ZMbuA4MRzC0GVs1C6WSPtJXxPQdxNomdnSl0cmz3p/ZJz1QqiVz94
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5yyqy5g4bxyb56gaznenzybpsrddriee
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5D64A40014
X-HE-Tag: 1798491982-834945
X-HE-Meta: U2FsdGVkX1/MYiZrIP73Gk0+a8sKgKd7Cgmwo2jRnFAg08Kk7B77w4LD5muP+Ao1indteIsThTMqoOLfQx2xv6l82ro+XY9MxAdf49drngFj52Y0Q7j6e8HUD9ZAk0hIcBDqlNSIlBzZRc2OdMqd92YrntSMxhvn8WZfOy2TTrDo4gQyGutoXMvXJ4j2si4/HqO5zTTeMQQWsYWM8C7yIxJz0h/4t6AxRmRQNMcZGQQ4DitAvthQ8sP0eu+Ni/beG/bKgspAmIMUZgG/XkQy4H5hK8AgGqQQNFEd8DETenAylHTyClEymJ4ZdSN5tu8M6tLDVX9kgJD4LjCGMiimNExHSAuwUTLbGvJqoukP46xTeXR1ayvxiIKkgB3TJxSs2AynRT7hmoHLy5Ig11ke0JM9SIdW9yhxJObyJgF4b8ng8kL819RScT4m+978IjoTNx58ofW9F6UbbOzwkBhcn6z7f46xsr4cuE2pduQfWt2gX1Ahs6+kdPjboo2ZNapIi9NJnJLuEBb7LvFv8cNa1uXpgmnXMpIF6cJ24EYom512nZdCt1nhjgqYUijl/LdUP0j+WpkjoOQ6VUE1rCbCcxUSOSyc0Etwc1c2+u1JLIv7oRfA7YzYSwfdEfwuUAq85QhSU3mWxYvUHoZwBu9LH79i8CmLwN6xs0aeFk332shmSPiOVmXsy3NBHeXr51L4MA8/3Kx9ccdZtmTlJRbS2D2MTn5ehje4orpmniVy/8HIClguFSak8lC86scnfyi7QU7q9QAbtRlVI/qKM6Y1NoV4SpgO3qpnNlrNBK1jrZdk6mDKeKQdxzXgvPCj3isi2lSYwCZ4hZvOwPNC79wZPuDloregqj7rnXbyrtQXie9AkMhLjNi+OFVugCpIU2TVufY1EUBr1uI4l9pxJGjmpES67J7RxVuXlf7OZvND3+S+27kKKPAzAHf45E+RZ76nfJ8DaQ71g9ZL49ACvfn
 COtZl1i0
 0ax2EiGEVywrG/rBdeOgjnsQ/dflLbtbJIxuAh6rKXlZyKQOST0BDICYzVne7QAu4F6cQ5PsHPb8kJuggocVLxMn2gZJMDo9krm0k3o9SnIDSUvUQLLkOy3yWNSrlfxaCJrdyyqoKDMzk+ykUK4qPNAT3YDhnBZQOgCsCezlV6gNRVT9OOajj8C61eDBRQ+A9qt34DiFZahYYvo2QFci1asQBqmOVzvsypilkAdx+w27FBFghz9YHhV8A7lAaX6ihrcTIhsCfDdCeL5ZM0xupD2R08yFzFGne/NlTrGMesyQmju6/7Vj4bYc98WdYAh7bM0+ZaT4SnvMBs2gKogfBcjLXqYFHDvWQk+oYrXEjumVgPS9KOxHMJfytHHvjaNDvuDNgThBU+eBl3mfatzdt7WajkAA1s0iV5V4tMa8cjMkifp73/T2GKWPtm0lvO7oD85MCxpTA5LZKbYGtTSRDTJ8bcCWjCFDK2Gxiv+rJumh4epJnQQMLyJCo4oqR5bPDYstrXAGfQFXu2JC7SmJ7DgCff6G5O+eBH7US5+2IZ5/JNvijRf+U1SC7sYd/nT+WDGULIQoKiBPN/une3CoMVeTGfoVg2UBLUbDA2bicqtdsUUj7kUjbkQB1FwJdQD69o7az7rFgUEbcfjkw9nb7gtzIgO8eujvmWk+QiiqP8Fe+pPikQ7aRWS0SMuUqPL9vIq2l7H1iIzc6OFXkjhElmM4WOtpEoMsG/Lmp3cjbQAnqSCbYJewebvxRW0v3W6X564BrYrw7ZWe7ra4A17sSTzqNW2e3qrMT8dx79pi1ej1k3SSQwiZedtrduDK7OtuecftLI9bvR0dMEr5myn9Uy3WGd0uRBeanSyCDP8TFTB7TctKMNm6htxDZEnBpqtPuORykkVW1da6pAQMWQRDU1doHwBdRF0P5l9nXiuErl0u8lRxAzwVHbnrYZyOJNfHm0UqXd3OSx9T5ZJr8Omp9AwmklEjj
 k/BWMQIq
 FhQp+0KnhP39jttVKeE03ucfViJUS8Iy6lYuH6g4pTtcibN7VVvYkRXtZhhHYdY2BJuE9zvQmPBjgPAkKjxVHU+c+FPW52lmLgcJ6LuPl7LJKdbSe7u2VmJ46RKLKyUXaU8uiJw4zfeMADZvw1nXn84ft3hQ6nMrZh+7EUFEz6hwddnkXwrHWA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peder Bergan <peder.bergan@gmail.com>

page_cache_ra_unbounded() calls read_pages() on every cache hit,
but only the first hit in a run can have folios to submit. GCC and
Clang set up a stack frame even when the batch is empty.

Move the count check into a small wrapper. Use __always_inline
because Clang 23.1 otherwise folds __read_pages() into the wrapper
and leaves the call in the loop.

On x86-64, I timed repeated POSIX_FADV_WILLNEED calls on a fully
cached ext4 file. Median time savings over 12 paired runs were

                         128 KiB     2 MiB
  GCC 16.2                 19.5%     22.7%
  Clang 23.1               11.0%     16.2%
  Clang 23.1 ThinLTO        4.8%     11.5%

With GCC the median time per 128 KiB call fell from 205 to 164 ns.

Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Link: https://lore.kernel.org/r/20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
With GCC on ext4, a 64-page hint with only the second page missing
took 4.0% longer than v1 and 3.2% less time than the unmodified
kernel. I saw no consistent speedup in ordinary sequential reads.
---
Changes in v2:
- Move the check and kernel-doc to a wrapper as Andrew suggested.
- Link to v1: https://patch.msgid.link/20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com
---
 mm/readahead.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287ed..fbb33c0426ddb0 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -146,26 +146,12 @@ file_ra_state_init(struct file_ra_state *ra, struct address_space *mapping)
 }
 EXPORT_SYMBOL_GPL(file_ra_state_init);
 
-/**
- * read_pages() - Start IO for a contiguous range of allocated folios in the
- *                page cache.
- * @rac: Readahead control.
- *
- * When read_pages() returns, it is guaranteed that all of the folios will have
- * been processed or removed so that ``readahead_count(rac) == 0``. However,
- * that does not imply that ``readahead_index(rac)`` will be updated to point
- * to the end of the originally requested range because, for example, the
- * filesystem may expand the range upwards.
- */
-static void read_pages(struct readahead_control *rac)
+static void __read_pages(struct readahead_control *rac)
 {
 	const struct address_space_operations *aops = rac->mapping->a_ops;
 	struct folio *folio;
 	struct blk_plug plug;
 
-	if (!readahead_count(rac))
-		return;
-
 	if (unlikely(rac->_workingset))
 		psi_memstall_enter(&rac->_pflags);
 	blk_start_plug(&plug);
@@ -192,6 +178,23 @@ static void read_pages(struct readahead_control *rac)
 	BUG_ON(readahead_count(rac));
 }
 
+/**
+ * read_pages() - Start IO for a contiguous range of allocated folios in the
+ *                page cache.
+ * @rac: Readahead control.
+ *
+ * When read_pages() returns, it is guaranteed that all of the folios will have
+ * been processed or removed so that ``readahead_count(rac) == 0``. However,
+ * that does not imply that ``readahead_index(rac)`` will be updated to point
+ * to the end of the originally requested range because, for example, the
+ * filesystem may expand the range upwards.
+ */
+static __always_inline void read_pages(struct readahead_control *rac)
+{
+	if (readahead_count(rac))
+		__read_pages(rac);
+}
+
 static struct folio *ractl_alloc_folio(struct readahead_control *ractl,
 				       gfp_t gfp_mask, unsigned int order)
 {

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-perf-readahead-empty-batch-32eb065b73c0

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>



