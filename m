Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06FA3606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeVyYlhG
Received: by kanga.kvack.org (Postfix)
	id C96776B05B8; Mon, 14 Dec 2026 13:39:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1FBA6B05C3; Mon, 14 Dec 2026 13:39:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0DEA6B05C5; Mon, 14 Dec 2026 13:39:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B73C6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0921BA8E01
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:08 +0000 (UTC)
X-FDA: 85543450776.09.17AE65D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 36DB2180013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:06 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CeVyYlhG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273546;
	b=ye+6F0dQPzr0MKEFQEWIx5CDwzkQk7cXoB80ReNFpv/Crty9W7et3Va2R17aFv2umkygu9
	GMMj5E3BOA0JYfdsMRNEtdAmbd0R5/oKs8ISH8vS3udmhZ45a9z+ovrVWdjCMpLb1od+4L
	nkLH0dwhKLMchHmqOWhgWVLhOr8g9f4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DMnOm0my1ivJ9zNJwFS00pmClgJ4WhxjSgo8rFOss6U=;
	b=LgQ9Jg2Y0FWPwigWPI3sJVjB3a0q2UJ9g+T2zvWTrPSw13i1FuceBJxdrP+CQLGc+fcP4L
	FsraEGXnPw3/ueAUsnkKPXZo7mBexhj+zu5I1E8r0AX42vwlzo0E+KpBhZpt6lcOY+cB1y
	R39jXt7FcjXkkRlMcwuasdAk0z09W0E=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CeVyYlhG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BAD440745;
	Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488FA1F0156B;
	Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273544;
	bh=DMnOm0my1ivJ9zNJwFS00pmClgJ4WhxjSgo8rFOss6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CeVyYlhGWiynbTtwhplfdi5QDRuG5Xr684ijmq/eGmp7e4gz3PoR/U5Rp765hptYL
	 sMrEhYmhYsA5Fj//v3QazdwMuteNnfoQMdKPX/qQEB0N3UwMVP2udYS3okObwLNZBr
	 MLhoX3513G4G2PyMt8I2MHIW0I4Kpz32UDK5o4Ng+tg6iBXD3G7c1Ff2pn/2xydy/b
	 aDXCBxYAMEb4wEQ0gEzaK+6o45Z23Mdt5boqZ5fmRhFK33Ex01am8liWB7N37wmIB8
	 riid0FleIGcd2V/jPOemdZwAqXlAYrXWvyxmC9VuBMDaTa/IalpLRB5ctZ+P2doOKz
	 p1H3PNJPdYswg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:15 +0100
Subject: [PATCH RFC 02/10] x86/uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-2-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334; i=brauner@kernel.org;
 h=from:subject:message-id; bh=LlkFw82qdtg7lPRV5rhKaTqI44njAh1G3iqWRmOrxOM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDerSWlUf45ko6MFJy8cgisMr/1+/Is1UDmpT
 TNS+aSXdFSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qwAKCRCOsFbVPuyx
 LQZlEADn0B9DlyoHql4BrPhsO6BycbNLNInQxcUf/EcVBvRzvavmKrqym7lqYMD8K3jEOTNiuv0
 ULIipe73rYSt1GbKbksEa/rW+5x9aXZYABZ7WtXroPBMc+x4l1kNGUGK1Hza+FNr4p7mTvNPpdQ
 8SV8yxkkad0Fiku3liONKp6n6DkZo1JKuWJROz5kehhv2TCmAT1khlBsd1WNeLfNY1139ARbRRe
 h1wm12VgfNeib8jinmV9PQj9oTxi2wNNMUfFvRAgEcrTys5UWyQSCIspluWP2P6gBf05xKYQFrz
 a8+BKq1wSZVQKUzlJJ1/LuPunBo09SwXzRFvpMP7pBWdJ1pXi+VPAyq3E0jBiNMLHelqrrODZ2z
 VA6FXBWa4V2he41x7GgTF4Ko7nDftyF/Friq8c1sQGiZgaWJ/IbO/v2LzNTjPsywcBjsEU66RU2
 iV9gcWKvBX1jE9DnNKMIJpQPTHRODFjutEVkqWFHGKnaR+EbqVKYE2V8oyWuV0/DMhMPZCIawBk
 QUhSPYsaG0zF0MZYfebyW3lz8t0wOgDDcuGMTKGITq5DuhCzgyhI75M8RnXIhnpcWmr6sIqn9Kl
 Hf5pEsMrt4U5f1HVZTsdf1LYbqGm2fhadM+qjZ5nHV0wGQdyhR90uUhLUyaOrDMqGHYTqcw3WAF
 TBFCvgpYD2SwR9g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ukd1pagacxrw9rwn3sjj3ibj48eqwjmr
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 36DB2180013
X-HE-Tag: 1797273546-579939
X-HE-Meta: U2FsdGVkX1+27lknSFxhvbuB7s5TWuYAFU8EqKVl3+X6RX/sKUeUMAGC7zBspyh6HJ3oUQ6UIHPPdjzOwSS/jKeNNdlSSVuFHLG1FGtIGUCEapDVTO9VAchSU9pT6p+5R/12Q0YEqRAIBNpNhveaUEjYnPVbZVjv/NR4dfB2oXtoMWESr6FLgPF9HjuC4q3TokgBeOYjk7fWQZuKXXAr+dHklsaMvdEmzWgxnB62+d5snONcG8IfMYUEwSjW52C8qwIN7XtUhUETplvU7tY1rtdWxQ2TXBJ10mX1BJITUoFrug50IreGB6iAWS0/Fz/t4dqw46wwsaLZYhyiipss8HXLoP8z31YAPC86AeMwc4InCUtpDoUbjuJdInUx3coEm1J9QvUQZBJHveqHl0yVLMTbDkgggILuF/ykEILEsRTYifWA1/QB/ECmhr4gVPAQthq1PhMk0xrHVmtoOb6JJ9aISCCaJi8fjSKeLdFj/ESNfuvFX5FnnKD7M2WpznM8DG6M4+3JOgS3wN736INXR0Yp9aVnpr9JWtxgcBQfVlTyBucHbx2V8e5QZad15MIuOI3Zb2G5VsC1YWaTCE8YcSxGT9QxjA+m634UgdOvHpuhoHpmAWBPV813DS/rsMbNJmF3NMO6ORmpi7uPmRfWWAdJlmf2bLzqzs2AD3et1ux25DXhr109gdjgOfMjBqGEy/xTmZWe3wtAuG0/O0qnHxHVvFEqeaxB/2teqdUKodcjmXMFhc7RnzwfqcW7DvJv8h+uS0B2NRhIu24QK3ENHqKElsXsPZvYJg/0C+ML84jnUmdAcQhT+DFSyrzOhdoGcGqXNW7Jvz2RtTFVCpmas5ptyttBYZGNRrErHg1xd192P9zeeIm8NFTqbSWHKFmJwlRLNMWELWZkU2/X0vQaQP/hT754e9tHc7nd4tkX7OEvjKxSCqlEsXCAgZN0STw3ZH3ov3s1xoGc//xmqdv
 2dM443c5
 jnRYVn7YmHzmSpc4qPKdNFklocICuEN+pAR1w3+LTrzEKK4T/WZys3cKNEHv2P4byarqcQWWNS6YErSS/wFIwRG3LfOqlVSkoS05OsiUscLPlr67JTg2mV0JGkn5bdL9rCuGrRzbEQw5EzMPpZ/NM7/acxbAUEEsQLd+n/Ys0nHoIsOWSHsCoQB4z3me+rlzOp1HARBIXvXdaerrpkO/Xkk3AEHuPVoeTy4IND3NWL7AUKckF9aNtfMK4f5ttered875eRqq5cQvYFZ5ECjvAB6vlCVbM0T9LNOTufdc+8xcTToAyzs+N/8SCEcuDeklPzkyYttchg2kLV3tEoxSSwJcrEAAvGby9n0dbDBEb2HIIPO2wAJvLWde4ZvMSFDhjqwhau+1YzWMZ595CP+0PkfwlaUVKeanNrmiv99m5RrvgDSkLC7wS2KpX482BMNFq9GpZIh7ItqAU5p7CkmpfzEfToiGPpDnOUi+XXZjeKOzNkQzQY3iUfrIvC1/qJ7xhd5DPRQowlPybDr8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call might_fault() in user_access_begin() and in
masked_user_access_begin() so that lockdep sees the user accesses that
are done with the unsafe accessors. It has to happen before user access
is enabled.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/x86/include/asm/uaccess.h    | 1 +
 arch/x86/include/asm/uaccess_64.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/include/asm/uaccess.h b/arch/x86/include/asm/uaccess.h
index f4700ad6b5ec..d876982d3de8 100644
--- a/arch/x86/include/asm/uaccess.h
+++ b/arch/x86/include/asm/uaccess.h
@@ -465,6 +465,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
+	might_fault();
 	__uaccess_begin_nospec();
 	return 1;
 }
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..39bfa2fb2587 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -74,6 +74,7 @@ static inline void __user *mask_user_address(const void __user *ptr)
 #define masked_user_access_begin(x) ({				\
 	auto __masked_ptr = (x);				\
 	__masked_ptr = mask_user_address(__masked_ptr);		\
+	might_fault();						\
 	__uaccess_begin(); __masked_ptr; })
 
 /*

-- 
2.53.0


