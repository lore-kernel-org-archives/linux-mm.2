Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C23EF606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt/34Ttq
Received: by kanga.kvack.org (Postfix)
	id 75C4A6B05B2; Tue, 22 Dec 2026 22:21:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EA246B05B3; Tue, 22 Dec 2026 22:21:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ADD36B05B4; Tue, 22 Dec 2026 22:21:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 256636B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0C3CEA93DB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
X-FDA: 85573798590.06.DB29CAE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 52A411C0009
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:53 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gt/34Ttq";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996113;
	b=I2stUCodCzkG9hU23c45TkOirT5xI2itmD2F7SfKRaCgp/xgiSH3n06ZeZw9POmH1Uho/c
	ZFl9UJppASHP7oyUdjeXuc0/YJsD1PSpTMpezNG4hu500GZU63qipzBRQxeEH2squsb6Le
	7olh89oRNGMa6opZ2OFpreNzajDi3uk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996113;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UnlMg22Gtk8xQ+sOD55NzLgPbuwV3BKAed7imfY6J78=;
	b=Bs0dVf9Q9EGacMuilK+Iw0HLNm1X07xNyT9OjU30p4wWpFuz3eICsbDH5O/53+jcxySbCg
	tnL5cI5N01BK8+SvyVaYawdCrN2VwBTzoGQntegyV1nn38pdx92yBLya8/EM09CQCaNl7v
	1nWShMlL7ltUG+HTLKA99blLTAxK8xs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gt/34Ttq";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A502043D8C;
	Wed, 23 Dec 2026 03:21:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595A41F000D9;
	Wed, 23 Dec 2026 03:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996112;
	bh=UnlMg22Gtk8xQ+sOD55NzLgPbuwV3BKAed7imfY6J78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gt/34TtqJUGpXMcZ7GRPw1qmxdrbsOCCjfP+UzwekAKEi2E9pGlsS4HiX6GgEAp1T
	 gnphngOI86c0zGR+orVHtWLx2R9JmkmAdzngYtQWf8abReqO1il9+V88abeeubNxA7
	 FNjEImo2SGCTFg4L1Ek2mgu4MBoJ+GpFBcQeo3uHwHR9bZ4Vh6YTH/gzoc+rEEG9hD
	 qikPQ3QCaVZog534Gw3tQjIWhlIKrhtRAp7kK3607SQY7V7+1cNcCHQawZxUmHA9Ys
	 2qreoa5gHpnCN25goq8Yd6uMFfIc2BaeZvwpZWtRdqgFDrHWEzmT+AMArlUiHUAUYm
	 cHWRRG/FbWL0Q==
Message-ID: <sashiko-outbox-285341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/45] maple_tree: assert the node size
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-4-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-4-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:52 +0000
X-Rspamd-Queue-Id: 52A411C0009
X-Stat-Signature: tiq5owpynb9r78k8pwrj5ronea37djgm
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797996113-444122
X-HE-Meta: U2FsdGVkX19C/FcK4ubyxYt2awJjXqCMXtq6fMcaonKnm4zzZ7LlWMJpsvXlokujifmiE+yuMo8ZYxft+3tPl7B2hllfkaU3BqpkXmjFr4ZhTzPvO9m0JgxCaIVV/Tb3EZsnAukGrGdfnioektcLIlPnwbYScvZenW8iwCd1UhkMMQrwl4PnCcjH7H7AfTatBgqNiVarSN/UgIqmFu+GaFtb8lg2aqhqPQPG1gXAVnzpYiPFD/NVJFQ04ld3FDUBGiobKR1qWhOaY5J+cKU/KkwtZmfBkugAsDMMmqgGqph7oHvO+9MBfgLdndo0DpLUZzzD+j9ftOQybY3cxWg/8dUrgZVSIKvWWQvvbbItwUKGEVMfrFo3tWRPF9o4RDQiQOR0blwLxMD8H5FkkSB0zB6cTkXt4eGTTtK0nZl1VSOochurC5932ltPzcemZIzfpnZOgWXMJKcdNSYUpDbr2X9FFEVaTGS+5Sqv2Odsa28ZAxVwUfZrIsYcHi9vdd0LI5itEjXpDdcCKiz4vDqpTPa+pjUXUBaR9KWPu6VS80yPpZMkp40LGVCZka19CwIUDtOKj4A/6D3F3RvO3586cILNGvnf2/ZX+GQoJF0eGCpZ53eBNrvOuBrGRtaOxnPZtgupLOU7w6lk7AzexR2RO/9bz+EIN9d7dNP67Kcq0v8/mvA7fwScFFrovMoUkitcyuhGAd9ENL5C4+EDONjziNChFpJ3wLNoFN5lxthxWrF7Z7KSrCI1CmDt0hJbDRGQV5xLIlv2MT+k41BNlnyypn74xMprhWKO9502vJTiNp2yeyE6DskAtYZ5ldIr6zWxSrrJmW3q22dIh58dolDHY4bewY+wfGGr4Nc7IrTknf+V+94Bzjr2DJoIZyWkvpecTb9gYaCHXNExVRYgqNSa5XcIzYYM22EWXTH7pMh6L1gKsh65g81A3s48Ktr5nlupSvhi9c3eqymv45tayWt
 u/31wmJ2
 dkCO+mZlH0+kvaqAl3aHX9AkGkkRFhj/IGPr6fKouUSfM9G18y/efwx0WRqRp3+3CHLGYZnf9xedQV2ni5hyhsdYWWBjaxO0ru8a5UVSwwOn382pTppwBbyMPlHJOBF873UH27ygT8tjGBWqRLl9do41soqLyyC8FclwvV4n4Jj7ao9ouVu0Tz6XzzyUOmjMvsiuCmP/9RbSW6bcSNG6kv1v4MjL4202s9huyUn2gOIHAaIaImK/ccUWcGlHNnudzZtShdUQU55eEYLs37cW1Sv6tc/SplwdSQCBCWPHawJZOTtyXTbZubWPF/xfgtkVwxY4Mu7/VIrIbSAD43MKxDVFnOTzBW681SQD2ocecCEFqV8vk4AwvltNU8/cVooS+pO9BhwB0D6LQtbRf2IyHCG00HDzIE3rrifp5D3D+QutYwsk4ev9nv2uFo/GTZehkxBJxh9h3l/VJvGPL3uwfJrgiP2XPYX8aijmFqjxbaBRZo39lBdl8Q0c1doO1sCgFtLJcNA9mDghiy7fodnM5FxZZtoS506xVHeEDJFPwjMWRzmiyBceXCoVF1UvoNFg/ypLmaMlUG4qzqECe9TIMJfjFF6cbXMCQQC1eMFaeq1diRfTLst5wbM+08lGZcBMI1CRIgBdIQ/FELRyCKPoDg3Zj4BT9ACdtyIv8ojlClslQkQn6bfxxh6aSBPKgPdZfSAfDsb5Re5uHR91Im4Ky7FcDFIgjMLeAI9VA8arivP9B1IjBZbQmhLYDJmvDD8rscenibdMhdozTxOFmC+46TPxOFsNtj48nDY6gOcJxszkeV4MBCe8alGUAuJDpD3tIzwlD9x5lZX6dFmpAPrcjpY5qYd3zLevXviJAYdwGKPGQMAV3D/Nd2NumIwKbVwaWTyDkr61S0sMCsiY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: 1-arg static_assert() breaks C11 userspace test
  harness builds
--

commit d433cce7a8bef00edf0a440ed638367a2c6a5613
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: assert the node size

This commit adds a compile-time assertion in lib/maple_tree.c verifying
that struct maple_node is 256 bytes.

> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index f7f51f1b40d93..9ef9126d18fbe 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c
> @@ -66,6 +66,8 @@
> =20
>  #define TP_FCT tracepoint_string(__func__)
> =20
> +static_assert(sizeof(struct maple_node) =3D=3D 256);

[Severity: Low]
Can this one-argument static_assert() break userspace maple tree test
harness builds under C11?

tools/testing/shared/maple-shim.c includes lib/maple_tree.c directly, and
pulls in <assert.h> before tools/include/linux/build_bug.h.  Because
<assert.h> already defines static_assert as _Static_assert under C11/C17,
the variadic wrapper in build_bug.h is skipped by its #ifndef guard.

Single-argument _Static_assert is a C23 extension, so compiling the
userspace test suites fails on GCC 8 (the minimum supported version) and
triggers -Wc23-extensions warnings on Clang 17+.  Passing a message string
as the second argument avoids the issue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D3

