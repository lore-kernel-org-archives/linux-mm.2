Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F11B606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwn088bN
Received: by kanga.kvack.org (Postfix)
	id AE4216B05B2; Mon, 30 Nov 2026 17:29:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A953F6B05B3; Mon, 30 Nov 2026 17:29:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AB706B05B7; Mon, 30 Nov 2026 17:29:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 688B66B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:29:56 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EC58F140BEF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:29:55 +0000 (UTC)
X-FDA: 85493229150.16.F0E2C58
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id BD17410000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:29:53 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lwn088bN;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796077793;
	b=ehssaKhX7InTgyy8BtmgHT4NdSd8yvPrktCJpzr/DUDg31r6BzCGaAfxPSS3MT+jdmRVJ3
	1PoGoUvQalPFLHyinoKbkhdlEHV9I0hZTauRu7cIkOc1Pu16kY7oYv1PynGLroYPIkx77P
	6200ZcatOawTxsEUcxi42hXburqqyRU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796077793;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=KiQH7ck1PR0OlOe8W3DId2hza9PP2/T4eVDClZHqTHU=;
	b=TVB2SQgNxGRHaXYTa7kSc3jc8EmPymPXvhf53fv6qeSN9+mqbG3mLKbqUrAb4nwb0OdM06
	WWmiQLxuP6hsLXU0kLlgQ1lI3l6BaD9Ea3idt1R4qdTimihWVXSW+PhBMpgcd7b0fGgqSQ
	g0glMTPaHSpL93To4PXWOYUmiNEx9+U=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lwn088bN;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3DB444040;
	Mon, 30 Nov 2026 22:29:52 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796077792;
	b=g7ILmfnlYV/I1HokGGSUegoEzRtNAHdOij7zutz1wIikFnshumRfjZ3dlOsNssX02gWT
	 RwmpHyBcMmxsHvEHNDU+F867v33fzWojF8DilrZBS5+FDQ/PVn5EsitA8H/iI9pmrM1PH
	 ozxi1ScflLTWXwv+RC2ygUaFbexaJduQlyeN5IYJyiw+gXuFef6Suq7Eamo+O9zLDREu/
	 gulAnDWkJ+UkZWWSBbuRvWmZNnEonlO0QsTbMrLKMRmH1MgAP4L7vYItYhDPVpaMDtbx0
	 Rr2z/Pd/PZgCGcaPPq3e2ZhxM4QNKMjRXEVmD25ZBxx2lxmNCurHWt86yU8vVH6mkoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KiQH7ck1PR0OlOe8W3DId2hza9PP2/T4eVDClZHqTHU=;
	b=lHOgZAo5y8dBRp12wy9Qzlm2T4kef1ElaFHUndp6S/KjFCLj7W7rNgIWxFI45yA8qEir
	 fismGT5AvFxeMQpwTurWp4hkv5qgUYtj8dMxyEEqApVtDgFWJDTpMuJZS/2kLeKm0uFui
	 WcCHrPR/u54L+cqye1FdQXNTFY0setkTa4y50FEtpZH2IpGubzO2k3RRL57ytAtlDqaM5
	 KdUK703fFK0RHDSAC/K1Nw9qCW65pKCa0+yv+amL2+P2+iA5zuSrJzgJKxxRLmPfEPJpY
	 ditpQrz+2lrTSum8q4uYrbpcRN0TFG/FSbxfKpc+eIKvhKyxvv+c5ZdpUZvI+9F8J8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65EAB1F00919;
	Mon, 30 Nov 2026 22:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077792;
	bh=KiQH7ck1PR0OlOe8W3DId2hza9PP2/T4eVDClZHqTHU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Lwn088bNjCPKm6BW+xjxV9N1njoC0ITSJLWQYt7/1sYDJOlvHW/HdsxTpGa9w6HES
	 rl/KxWdWdnVYSpCES57LoxKbV+2Rv03NLV8hl6Sgt7JeNPaxiSQqOmOd2oxwkAYhSQ
	 QfANVPawD00IEY1sE4Ul5AFUWRlsRMsHXoa02cdUifjvYwV+pD8HUoe5G17rH10jhg
	 kvMOpPlIuNwz87sxQCwpDpufiYdUNdx6TXoWVemYyKCAQdeLVtVsCiyEC1L6jUUCi5
	 vvD3JFqD5hnIAnIu6r/T8oi8Dz4FGomkWZa/eQmIwsesT4whE8OrWS96bCx0z7hunW
	 3MtyJCR9XF2aQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDC524EA8A;
	Mon, 30 Nov 2026 22:29:44 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:29:42 +0400
Subject: [PATCH v3] slab: fix the kernel-doc of kmalloc_flex() on counter
 overflow
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-slab-doc-v3-1-e4c8ba976456@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ7CIBQFr9KwlgYowdaV9zAu6OdjMdoaaIna9
 O5C3TTG5SRv5s0koHcYyKGYicfoghv6BNWuINDp/oLUmcREMKE4F5KGm26pGYDyupGgmTSMKZL
 mD4/WPdfU6fzlMLVXhDH7edG5MA7+tX5Fnnd/spFTThvLpbGAcg/18d6+J+1KDaVGkstRbN1m4
 4rkKqU0ahAWoPpxl2X5AMBUd9nxAAAA
X-Change-ID: 20261124-slab-doc-1894ca04d006
To: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>
Cc: workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 linux-mm@kvack.org, Manuel Ebner <manuelebnerli@mailbox.org>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796077783; l=5017;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Jrgj+eUt+w0IYW6f5GUHLG6XPaXv9nnJ1P3hHErAsJw=;
 b=wCDwuxwSAa6xehI69FDM0dBmXxJlphq4A/HKopau3faNvvHDX+GBuWAjMFsabOUpWr9R7s1cr
 KLRYqyhY8gLDKAs1TIPxIf8AIgisPSpoOlYhFPWuYhAuXyCbAMQbGo/
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: BD17410000A
X-Stat-Signature: na7f9yrrq3edeucxpb8izfdf99j46ttm
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796077793-598224
X-HE-Meta: U2FsdGVkX1/inI+1Jb3L6fg9aDbxrVPm63SmUzVnIa3NiVU3k37nr9Oj7UayXqzI8euU0X/4kkcp6aKAIwA79Uxf0PjBG/oxYeNLrUWlXt5323UaJ/SRYD0L/KSR4EUzrxwz/LpchdDmkLNJaovmrafiTTwuR1H988KErVJycdCq8b+S0+X3Q+0C+5KszU85K8/bSVNn0aPXyUl4boIvbCnNJq9Pru7XfougmSjONTqQrFDwg23M/H41Db7LiSD+9/VCntFQ07tK3cyidio/scphQHTHpkeHRqugw4Cm84aCJchaBqKWUJC0ODSFWYl/HxV16O+ABgp1EXe86lb2+uUXRulfNyoykxJrGOxPno1RQFb6Q+1RSGc6G6qIy2J9F88boUl9rhb7QWNH0+RteBT99afkyv+7HBaDy+FlvpOVzj5Z4A9J02pJCh+hAPduUKv16AyrTMxKjje12eQb2O3htg/CDo8gX+uSAs7G9MYhSP/Hv98eJKKUNAmZEQVcZqQAOsIVT+ef3Y8DvFCyL3hZzVtKhcqHemsNeVN7aFNwgfgzpRjP53/Bdam+FARb5clA3y57jkIY0VMoYsO5dB+oJGTh7IXbIghSScI6uKmVZa8GWKw2yaf4Ktaq3eN3hT0zsRtju3jvYvHUK5bkv9atwxFO0rmxAmWymMxCGJ3Z50BtkbKcuRPLDlVDTVLL0lNvjxfFyP0FlGhMJKTE+m/RDcWqIrCdTxkHVz1/GziWe7NdZ09mZQdmQhYPaoQyIqMMipobXTIUHVx70HbTnZMKRgbgADtXnbc0SJgySXM57OkpLmgT2YwT/3k5aZwMfCsi37YZbWta+7fKT9IASFC8XLpVPUEG2QlJ4CPvOdvcNufBqsxRodQox+jEbueHgw0MATgzaRYHaxF+yKQ0afVxhjtMVpb1DxPF8T1lj9sy3Z5PfWD9et5EGRkJ2aUbwxnsbqz94qfYEfEk//Q
 xHKdxRtr
 3gCWqGkRM+mSsY0yCCC9EwJzGReHy1/cdNAlCpuJuBOr1M6BWX2cddBSizPGaaoGeVE8YhhHjkE1vW2qiTQqe8Ft7egPdd6qvabr8UjKx7JH/qrgictMQuvDE2xEwb1P1sjdxK6iQlTA0lteTatqU/94O/XUceO/gO+DOejj8PdxiytyybY68UFuj/7RcAqnHjGJnbSTCiWtkywLcziG25kgooAUgWHX41a5K0yNMjN3zQGeb27xwnp1vSe8SVJi7Ren8J2PWR++coyeDsaIvewDpznpFjlcHn6DZEfxsLCV3++zIIE7nvpEFpQraS0GevzFVkQJKGlrXWCgEfCyM+jlOUsG5k1XNt0mF0T1SsMW5YU1Fmsdp+GowfEdF6EM59yH+/pztsP4zWiqKRD8qmG+nz9XP0LpkB5tw/ns6y+kL6OnreB0aJn3vob6GW8sFayTacr3pAfpfewOylc77XdMxXuYbhOqtAJ7VpgSlcobsiTdJAEU152k/0D745wjCXlP61ZqLFwhY4lH4r0oWnh+62hMcFsEvbuxBp3W6RWC1zLcghoJvshhieVIt4YDpn7lYr++nWGbSVMKCkIeI9wsnwv+9MHa4p3JnRIqWJdaSvpnxCrUu7FwdAqucsxgGFSfGIo5QZE79rByaos0KH1+GagnnN6cde8VhulfgBx80xzZvUntpfhtN86pNVVdrQaiTRLPCw/XZZaucFIi63pzZRut3dfUKMlavtb/Rx6FLFPVVTzAdx8oe2RK/3TUidNSRktkEQo1liwWMDsnscq/y981P38dUDqbk5cIWBImYlAkWVWtGnglcgpGoAbxTwTdqZOqQRAHXEfPVKKyH7w2z2pxkxhaMh0o9aB4QFtIL4gXio9rgW7c8lg1j4ySx/0cnzw5HawxUxU2S/XmTFYbFgFgwcGnZPXCDvyZtsx3OaHCsMr5NRmb2VA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Commit fa5c82f4d2bb ("slab.h: disable completely broken overflow handling
in flex allocations") removed the counter overflow check from
__alloc_flex(), but the kernel-doc and deprecated.rst still say that the
allocation fails if COUNT does not fit in the __counted_by() counter.

Update them to match the code. While at it, fix the Returns: line of
overflows_flex_counter_type(), where true and false are swapped, and
mark gfp and GFP_KERNEL in the same paragraph of deprecated.rst, as
Manuel Ebner proposed.

Fixes: fa5c82f4d2bb ("slab.h: disable completely broken overflow handling in flex allocations")
Link: https://lore.kernel.org/all/20260909141255.1367539-2-manuelebnerli@mailbox.org/
Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
Changes in v3:
- Mark gfp and GFP_KERNEL in deprecated.rst (Manuel Ebner)
- Add Reviewed-by from Manuel Ebner
- Link to v2: https://patch.msgid.link/20261129-slab-doc-v2-1-666aeac2fcc3@mbzuai.ac.ae

Changes in v2:
- Shorten the changelog and the comments (Harry Yoo)
- Rebase on slab/for-next
- Link to v1: https://patch.msgid.link/20261124-slab-doc-v1-1-9f14dfce47c8@mbzuai.ac.ae
---
 Documentation/process/deprecated.rst |  9 ++++-----
 include/linux/overflow.h             |  5 +++--
 include/linux/slab.h                 | 10 ++++------
 3 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/Documentation/process/deprecated.rst b/Documentation/process/deprecated.rst
index 22a5e62c92ea..09c6e45210b8 100644
--- a/Documentation/process/deprecated.rst
+++ b/Documentation/process/deprecated.rst
@@ -404,8 +404,7 @@ become, respectively::
 	ptr = kmalloc_flex(*ptr, flex_member, count [, gfp] );
 	__auto_type ptr = kmalloc_obj(struct foo [, gfp] );
 
-The argument gfp is optional, the default value is GFP_KERNEL.
-If `ptr->flex_member` is annotated with __counted_by(), the allocation
-will automatically fail if `count` is larger than the maximum
-representable value that can be stored in the counter member associated
-with `flex_member`.
+The argument `gfp` is optional, the default value is `GFP_KERNEL`.
+If `ptr->flex_member` is annotated with __counted_by(), the caller must
+make sure that `count` fits in the counter member associated with
+`flex_member`.
diff --git a/include/linux/overflow.h b/include/linux/overflow.h
index d0f04436343e..2eb5490c2f2c 100644
--- a/include/linux/overflow.h
+++ b/include/linux/overflow.h
@@ -566,8 +566,9 @@ static __always_inline size_t __must_check size_sub(size_t minuend, size_t subtr
  * @FAM: Member name of the FAM within @TYPE.
  * @COUNT: Value to check against the __counted_by annotated @FAM's counter.
  *
- * Returns: true if @COUNT can be represented in the @FAM's counter. When
- * @FAM is not annotated with __counted_by(), always returns true.
+ * Returns: true if @COUNT cannot be represented in the @FAM's counter.
+ * When @FAM is not annotated with __counted_by(), @COUNT is checked
+ * against size_t.
  */
 #define overflows_flex_counter_type(TYPE, FAM, COUNT)		\
 	(overflows_type(COUNT, typeof_flex_counter(((TYPE *)NULL)->FAM)))
diff --git a/include/linux/slab.h b/include/linux/slab.h
index ad645967a3ee..5d67144c5a81 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -1092,9 +1092,8 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags, int node);
  * @COUNT: how many @FAM elements to allocate space for.
  *
  * Returns: Newly allocated pointer to @TYPE with @COUNT-many trailing
- * @FAM elements, or NULL on failure or if @COUNT cannot be represented
- * by the member of @TYPE that counts the @FAM elements (annotated via
- * __counted_by()).
+ * @FAM elements, or NULL on failure. @COUNT is not checked against the
+ * type of the __counted_by() counter of @FAM.
  */
 #define __alloc_flex(KMALLOC, GFP, TYPE, FAM, COUNT)			\
 ({									\
@@ -1137,9 +1136,8 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags, int node);
  * @...: optional GFP flags for the allocation (GFP_KERNEL when not specified).
  *
  * Returns: newly allocated pointer to @VAR_OR_TYPE on success, NULL on
- * failure. If @FAM has been annotated with __counted_by(), the allocation
- * will immediately fail if @COUNT is larger than what the type of the
- * struct's counter variable can represent.
+ * failure. If @FAM has been annotated with __counted_by(), the caller
+ * must make sure that @COUNT fits in the struct's counter variable.
  */
 #define kmalloc_flex(VAR_OR_TYPE, FAM, COUNT, ...) \
 	__alloc_flex(kmalloc, default_gfp(__VA_ARGS__), typeof(VAR_OR_TYPE), FAM, COUNT)

---
base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
change-id: 20261124-slab-doc-1894ca04d006

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



