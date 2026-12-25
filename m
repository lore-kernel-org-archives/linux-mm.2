Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09C23606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 16:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRCs06wZ
Received: by kanga.kvack.org (Postfix)
	id 9AA5E6B00EF; Fri, 25 Dec 2026 11:47:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95B476B05B0; Fri, 25 Dec 2026 11:47:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84A766B05B2; Fri, 25 Dec 2026 11:47:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DBF9B6B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:47:41 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 261C7C0170
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 16:47:41 +0000 (UTC)
X-FDA: 85583086722.13.33B0EB9
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf13.hostedemail.com (Postfix) with ESMTP id 46FE820005
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 16:47:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YRCs06wZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798217259;
	b=lH0nazz2xHpcq/JLg9unE2yjBbXhgDFLv7e+60krBcHRSSWk45qHmAqQTt+LT1+zTPg1WS
	L8BA/dVrdMM7Dd/PkIY6yKmbibCoVoZsQjlxmVmJM3oqmBpm3TQDqTfs1VUcDm/a5rkfC3
	/yUKPNnFtnplc2WcxihLVsy9x1I93dg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798217259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
	b=ci9s/5xkX0v9j9FX53T+agMivPE6tEAQSkHfcL4+iWP8V3x3tapyBTNRxAxsKtxKlSeU1l
	tHoEkkpjXCwr2fJSx40AP3jTcVCgEaCORpKNouFiBO2jiE4TC77fgRgmf9UZ5Kz1XiANcy
	CmZXBjfTZiiAuhXV7Zoah/addn8wYxw=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YRCs06wZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38af265f23cso7542907eec.1
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:47:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217258; cv=none;
        d=google.com; s=arc-20260327;
        b=nzp3xzaIykfQ31UZ3b6iPmUlB0zMbDapC6KXKtUrP2ETSURkflUtji2z8BuQISYYFe
         7/te2lCHZ+N4yiGIS0Ia+VVKTVxwDDE7zG28N6cptXzIuJQa1TRA/RAbg3yVbFJU/Omr
         dAzlm7ZGC4NyVowt+qNwJAFSOtROIBERGAtADYforbl/ySXdwoympFYISryg9icNpd7K
         TvYhxWNx5PZo1EpDBhR8ZSVh6AsQh4bn/p43OxXrou77wRmK+rhIwzu1X+caiY8BdR8F
         ZmTtZCY8xyRKunJEwzCEOxMEYlzTGT9VlJ9dfk4+XAhxrQ3qdJR7o8AGOjQv/Wv1Vcfk
         F5nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
        fh=hGN3c8Iq8n9P9Ib8vS4IuWjNfnuNc51CP3wK2q1w9fw=;
        b=r+x7o9hZa5DYAcVyoR/RgTkd53ZL7QPJNT2rcdZyjqiJpGLYTMpfOMuVBbTry6adt3
         oS1M83CbP4KNl0CFXLkCnybRUegzsTGG4rThhnNucOuDJsJwOEPBdUQnF9Vpnw8Y+93l
         CbFSkEHQ7kVfUeJO5RXO26nir5CvjtvqUzRFc5iNjO7MUhPu3vE6TDGXX6PGR/WOswGJ
         tmHiA0Mi3yGkhccvvZBCNldtG4WLGi12W8yfR9iWqUeYFQcexbOFTx4CogKB2jpiZfil
         ycEGjRM8bj+JPsOlE2nRsBkFRJNDwMh9xQoV+qEadNFpeMY10FDOKexerOnjn0H4AmA/
         ftLg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217258; x=1798822058; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
        b=YRCs06wZYnRZvC5bib4eQyoznBR9/A0A2Mcsu6wnwwPB8EFUb5sSBvHBZjw6ueXo//
         pBP4KXySqRlOvvDPhTLqbIW6dGSTRO2dlEqHix3kZW8Nmmw+MBwb6eiJnmXA7KJI8+UX
         q1WZ7wtiZtGYnRUDAuWP635ysZG9j5oP77+PC1O/oNg2zwGjfH0M4jgb0KvPUR7TJ+px
         FjRTg/l5VbeNlIFSdNbZgJO3Ck8OLnTT4PlWC9CpsmQcmPpPTDZaUuS/s0whinRnTzFB
         KxdulUDyCc0naLWrj+CfqN3B62cLzqo/+58/uKz7A4W4a1R37zQA+lMDwNrqmh3KAllg
         1Yow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217258; x=1798822058;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
        b=RX9x6WpiXZc1IOwBsl9GJ07MWIDntHwMb2MrInNRWUEwo10iHlTf8jARzTspvF+j4P
         5Vv3+MguUN8hZQoOAttEn/ViCYiMPxPjO1yYYe2dcwUNkHKIVfwarWtoxxZfqu7Kxxa2
         5qyRzYwTPbLh2hL6QdWBLmRYqZcUwlIjwiALZqqpvk0faafaCH6Mm0a1pGVN77nq2u/g
         MCZQhaqGrCVfwyO0jv//KhHnWpHo26vBtL98JY5mo/fWX9NvTfzaX1i+VlFYm/w+ncWq
         U4D55pX+Rds3BCOfKMBOghbTZ2yzjUAPXFDSmXGmP7ZNlEYtwoFRqUgBCoLNpeHtCe5U
         +drw==
X-Forwarded-Encrypted: i=1; AL+hErFqAFhjLZm48+pAN0pBMRIuL1uFOYN0QIR4gUic1eO/pfy3WwYQCIKERzadJh30qES2Fz3dqZbOIQ==@kvack.org
X-Gm-Message-State: AB4q+uGgzOvdT+4uGzkpBFjXkjr22HhKJQgrGzjnAnUhB72xjUaIb8Gx
	eaheTZ9qhtL8mfhuTKVf4p54gBR26j1E/mh/BPZT1RK17EA4JHUMvXQ+/qmgTKHJO8EveUy1PcN
	Omjwhgu2lB2IHnW9cmDOXlePFZN9gxjs=
X-Gm-Gg: AZFdTZcprD0D4gc5mZn1NGJjY/+HJ9vrw/BLsU3or1yflWcM6Jj+t6E+XufxGJjLK/b
	FCGmg0XNEMRTwzqDlypo3cuPAt2RNqTsQK7R3nztB1cSzSwtXfuqJBOawmv2iKERWR0fX6kpyx9
	aIxHoKs01bIcdTJV6y6Wos0/I6yMcTix6km5az8SDlO3it4Wqq9MX5/qDcaJKeYOhsMRMg9+6Ut
	PhAlvLP01F0vXnFg+OQV51wp4KsHEKRDFBH6CaJgeEi7oNQbsrwT9GnbNBpxk+M1Tt1/kZLmMaV
	E66Ub7a5KAzUGWcBwNuqs2tMMDHjsHASExeYYWjuLbdmOpU5kpWt5RLCscWsnL1O+39CFwebj29
	jAZZOedsFsJq3GLU7tZd/a8gMPtm0XgFlEzcYbJDhnJzrcmhWJM/60YyyBRUm4+RQn2s8/f4Enm
	ZO3H+eiV89Z2s=
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38b27837dc3mr19106093eec.27.1798217257784; Fri, 25 Dec 2026
 08:47:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Date: Fri, 25 Dec 2026 21:47:25 +0500
X-Gm-Features: Aa3M54o6OZ-ZS9IheJV9BiMnm8b-YIpbKFNOW_w3BCFtZgoafH9nlmUXtvHMucs
Message-ID: <CACU=E9ytr0AZfH1s=W9QyUWD=sZ7i6ufK0Fu-2N9Bv8Ozd2-xw@mail.gmail.com>
Subject: [PATCH 1/2] rust: docs: remove consecutive empty rustdoc lines
To: ojeda@kernel.org
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	gregkh@linuxfoundation.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, lyude.paul@maintainer.cc, abdiel.janulgue@gmail.com, 
	christian.koenig@amd.com, igor.korotin@linux.dev, johan@kernel.org, 
	liam@infradead.org, phasta@kernel.org, rafael@kernel.org, 
	robin.murphy@arm.com, sumits@kernel.org, dri-devel@lists.freedesktop.org, 
	driver-core@lists.linux.dev, linaro-mm-sig@lists.linaro.org, 
	linux-block@vger.kernel.org, linux-media@vger.kernel.org, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="000000000000e118dd06637814a3"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 46FE820005
X-Rspam-User:
X-Stat-Signature: 718jq4jqxco8r9zxr57dmyjrzgx8t8co
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798217259-510931
X-HE-Meta: U2FsdGVkX1/xdei9PmH5Bz/1qO6JGPmv1Q9TsHthjyAwPYF7blfucswAbWZKdzv7MrCdfdg8VK8yWn+V86zCnv8Q/Ai9rLlXMQZJ6QoKLIArDcRhu6Ndns+H2obJw4OYd+9mkEHQkCvz4JVa5pJNjHbcLhwwWih3UzybLm9o3IfgyTDXpOmSDR2ziELPUcrcKH5ha0ovqqzncj0tXGiJrlL9eQ7IbjVaopTCwhpKNU5QaNY3AxjIArY7W+Nz5sOKx2FMzuuwF9Y+Zb4fdbi/f+YV7g+SU1raaofSQJLD2vkjMG5YWRiXFfO3FrGjV/3fqK/6+bFDqp7sgU8f4BRZNByN2zud8SaMJEERqeCiRvlUK8PmL4uC/VyeuAd0G7Qru+o/kht8i519iu+1TK/xvsryvo0q9Ndd/3KIq4jKPF25oDVdgoVtu45qek/7dgbu5AySRMGjReToDjVPSARumpCwmNXY6Pig20RegXc+an3rBPWmy5LdXY7PHdRYYgfHu1oJT8UieH1RzY8dnGKB93Jq/5MR15Eq3iSFXfkmvMIe+MkDt5xOuD+Uqhfhpyl5bGXpDLKWDSnCB/pv4JGUCl0lp3rk1rMS0sSGZaKVi8L4J+HTHbhHcn1dh+CezenkY4qwjoKitm2Bsi1gNF48L0f4vo6M+Z3Q7IVVYtavi+Ypmh2w3NbPxozSwDx5fQH6aaeUfGQJ31YEf+vm1eWuXQYaonEJttGxc9dG82Bni8ixGF3YapWcbfnYqY4GhFdrHZOHt3aL1bYDiXxmMILWpWOtlt8/sBRgEj9zITp0LUWs20WLkgTbnP68hkZWOqEACXfXOBEjncwJ8SKg/lY4E5uSe5QoW939WrTqMCu4VqZMch7NQQHBOBHuBA+r5f1fxvZK0ZRIlXwXqQLadGSRkgWZh0nJcg2AGwdtKWrDKONmbsaopGBKGEt2RYFURuYlbYx76Xzylb3uAmgMImf
 4tOCH7kQ
 xbwLwyc+KkiJA4/dd8VXde/sLtGxvxzHgJ9AQ8JbeTAr3Uw7TCWlIee9M6vumqlx9Pekv1SEBMzYqcsvRDomeDIgOlbjCid/gnEJhB1TL/0uE5NzVD4aaNY6GlAlx1B4wkP4ywHrzeysg8bGtFTcXVgLgdudc18Zqth32HzS7yEcn5vqiRCHFnpkY1OqapjAYiYYinAJVYfpSMI/XpjrgvTTGVdhTJN4hWkYeTaMvSJs1SBkqDc6D0EEw4Ffi4J78iVLKAmqbnd/BEtyir3qv6CotgFVpaky0gcDKS8lt5NFP0iwzMbAoy+rp7/gjaX2BH+SMsMyfnKnZ4At2J/I4HCAaJAlFzCa/QrxIKPewF2ZaAA9IZkb50Pugq7MqOebJCXvw5w07CQCKMaMKu5qjHqpGGn532ZcWWSjMmvXgm/WkricSMWob5WjVfajeoD210+Hq43TOPstZHh1sy4sUEKdeJkrrc9x/S9Hi0KdnjwCaT3R/z9fX32QtdBBOYV31bM/CE3E5kc5sKULJdE/+0/7usAmwYTr/DnZjy9ENZuTpM+YkrPj548APYabZW962woL9waStE4lUwnJXccvoMyAAELFoXjToPTVPiOtEQlHaO4YHKoif2iAs8FBFb3zGXEIzZ/VO44HC6ljftU4nXyqBWE/W7GMzEXDTHzTYkI8AMXFQVxi1Zk2STjVx0mBFen693eIv2w7Bfd5QaZLDzbRg7Do7a6p+OzCL4lQHQrUdwk8BDnW1rj3mgIkC36Y4J7+nMMHF5CQgyn78U7jGLPXg31osL+6KIHNL3OJbwvJ4ySoPgiI2Ip4vG+Wk/+FjTKdkOCuS2Xz6lPY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000e118dd06637814a3
Content-Type: text/plain; charset="UTF-8"

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs
b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions
for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for
bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs
b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync +
FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline",
fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {

 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into
a red-black tree. One
 /// can be obtained by directly allocating it
([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

--000000000000e118dd06637814a3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Remove duplicate empty `///` lines in Rust kernel document=
ation.<br><br>Suggested-by: Miguel Ojeda &lt;<a href=3D"mailto:ojeda@kernel=
.org">ojeda@kernel.org</a>&gt;<br>Link: <a href=3D"https://github.com/Rust-=
for-Linux/linux/issues/1109">https://github.com/Rust-for-Linux/linux/issues=
/1109</a><br>Signed-off-by: Mubashir Ahmed &lt;<a href=3D"mailto:mubashirri=
ndbaloch@gmail.com">mubashirrindbaloch@gmail.com</a>&gt;<br>---<br>=C2=A0ru=
st/kernel/block/mq/request.rs =C2=A0| 1 -<br>=C2=A0rust/kernel/debugfs.rs =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 -<br>=C2=A0rust/kernel/dma.rs =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 -<br>=C2=A0rust/kernel/dma_b=
uf/dma_fence.rs | 1 -<br>=C2=A0rust/kernel/rbtree.rs =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0| 1 -<br>=C2=A05 files changed, 5 deletions(-)<br><br>d=
iff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.=
rs<br>index 6115f9a..3d5c528 100644<br>--- a/rust/kernel/block/mq/request.r=
s<br>+++ b/rust/kernel/block/mq/request.rs<br>@@ -37,7 +37,6 @@ use core::{=
<br>=C2=A0/// 4. Request is owned by driver with more than one [`ARef`] in =
existence<br>=C2=A0/// =C2=A0 =C2=A0(refcount &gt; 2).<br>=C2=A0///<br>-///=
<br>=C2=A0/// We need to track 1 and 2 to ensure we fail tag to request con=
versions for<br>=C2=A0/// requests that are not owned by the driver.<br>=C2=
=A0///<br>diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs<br>i=
ndex 2beb55d..8cf4833 100644<br>--- a/rust/kernel/debugfs.rs<br>+++ b/rust/=
kernel/debugfs.rs<br>@@ -568,7 +568,6 @@ impl&lt;&#39;data, &#39;dir&gt; Sc=
opedDir&lt;&#39;data, &#39;dir&gt; {<br>=C2=A0 =C2=A0 =C2=A0///<br>=C2=A0 =
=C2=A0 =C2=A0/// The file contents are generated by calling `f` with `data`=
.<br>=C2=A0 =C2=A0 =C2=A0///<br>- =C2=A0 =C2=A0///<br>=C2=A0 =C2=A0 =C2=A0/=
// `f` must be a function item or a non-capturing closure.<br>=C2=A0 =C2=A0=
 =C2=A0/// This is statically asserted and not a safety requirement.<br>=C2=
=A0 =C2=A0 =C2=A0///<br>diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.r=
s<br>index 580e1c3..3cd8982 100644<br>--- a/rust/kernel/dma.rs<br>+++ b/rus=
t/kernel/dma.rs<br>@@ -398,7 +398,6 @@ impl From&lt;DataDirection&gt; for b=
indings::dma_data_direction {<br>=C2=A0///<br>=C2=A0/// `CoherentBox&lt;[T]=
&gt;`:<br>=C2=A0///<br>-///<br>=C2=A0/// ```<br>=C2=A0/// # use kernel::dev=
ice::{<br>=C2=A0/// # =C2=A0 =C2=A0 Bound,<br>diff --git a/rust/kernel/dma_=
buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs<br>index 40be89d..d3963=
55 100644<br>--- a/rust/kernel/dma_buf/dma_fence.rs<br>+++ b/rust/kernel/dm=
a_buf/dma_fence.rs<br>@@ -683,7 +683,6 @@ struct DriverFenceData&lt;&#39;a,=
 T: Send + Sync + FenceContextOps&gt; {<br>=C2=A0///<br>=C2=A0/// let fctx_=
data =3D FenceContextData::new();<br>=C2=A0///<br>-///<br>=C2=A0/// let mut=
 fctx =3D KBox::pin_init(<br>=C2=A0/// =C2=A0 =C2=A0 FenceContext::new(0, c=
&quot;dummy_driver&quot;, c&quot;dummy_timeline&quot;, fctx_data),<br>=C2=
=A0/// =C2=A0 =C2=A0 GFP_KERNEL<br>diff --git a/rust/kernel/rbtree.rs b/rus=
t/kernel/rbtree.rs<br>index 938c1ae..75f1fc5 100644<br>--- a/rust/kernel/rb=
tree.rs<br>+++ b/rust/kernel/rbtree.rs<br>@@ -1176,7 +1176,6 @@ impl&lt;K, =
V&gt; Iterator for IterRaw&lt;K, V&gt; {<br>=C2=A0<br>=C2=A0/// A memory re=
servation for a red-black tree node.<br>=C2=A0///<br>-///<br>=C2=A0/// It c=
ontains the memory needed to hold a node that can be inserted into a red-bl=
ack tree. One<br>=C2=A0/// can be obtained by directly allocating it ([`RBT=
reeNodeReservation::new`]).<br>=C2=A0pub struct RBTreeNodeReservation&lt;K,=
 V&gt; {<br>-- <br>2.98.0<br><br></div>

--000000000000e118dd06637814a3--

