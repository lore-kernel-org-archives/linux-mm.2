Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D4D1606A69E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4ZpN6yN
Received: by kanga.kvack.org (Postfix)
	id 989236B00EF; Mon, 30 Nov 2026 19:35:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 961336B05B2; Mon, 30 Nov 2026 19:35:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 829006B05B3; Mon, 30 Nov 2026 19:35:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5BA876B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:35:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DD3A3120AFD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:35:27 +0000 (UTC)
X-FDA: 85493545494.01.06051CB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3BBA28000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:35:26 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K4ZpN6yN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of jszhang@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jszhang@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796085326;
	b=pshrdr6MTduEy8v4WC++QXxCr1O/HrulYVGpfMphQXlLRSigH9KYysFn9c3EkomC6B2RQs
	RIX8mONxlA6hh5O8spHghMPv1t9DqOVvU9EQm/YXdlq3uxwYtKsxixaCaBLCZ+OU14ROye
	YIptjEGa6DCyDk1WD+eC+oiqrBTT4t4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796085326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NzDo5WR0b2EaxtKXTzGtVuAon1B9/q2VVP3mIFv9+Wk=;
	b=n5GJfd+aSSEp8YFc56LPCoFn9oWC4BfCZ5o/AT+U+OKpVWYi5uD8kPX4z0HK4L/cShJ9jp
	a+ReZYKxgw+74+4WctJjMk61C0IPK5e8fRl56tV+NY+sPPvJWYsia/nr/Tdpvssu+LwDPm
	kLEluM8s4gkbnsj1Ywz7onqwy6pawCQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K4ZpN6yN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of jszhang@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jszhang@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25315418DF;
	Tue,  1 Dec 2026 00:35:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6C41F00926;
	Tue,  1 Dec 2026 00:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796085325;
	bh=NzDo5WR0b2EaxtKXTzGtVuAon1B9/q2VVP3mIFv9+Wk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K4ZpN6yNEWjBgWdEdGqnIq+Ii5xWSqhtdNMjQSjn3YQ48KaKw8GIyutrcGCjVW08n
	 uRmbtnqaXWMxbSTRBRNWSs2N/O13ylk4KHffZeu7PGar2vU9Gb9gEahMh4jnKpb7TS
	 NJNDppJ3syap5gaUXPrZnWYTDUF7GbyKj+8M5dFYcndF13eB5sA2ncKEdNXxJrT/+l
	 uHFZXyznP2jLWwNg7htqdkbBZyT/41wO62wEr1iuRbbR/fowkF47AicnjLo5Ry+48H
	 D1PqDsakD+WetNGhOptAeAvCc2j/2MKdoZdopbOScVDrhBV/gyj6utdpUSsnCYjx/M
	 M22gvNzrnuNRA==
Date: Tue, 1 Dec 2026 08:15:03 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, kasan-dev@googlegroups.com,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/6] arm64: entry: Always inline helpers used by
 non-instrumentable paths
Message-ID: <aw4Rh3x1Orng0oW2@xhacker>
References: <20261109114500.20298-1-jszhang@kernel.org>
 <20261109114500.20298-3-jszhang@kernel.org>
 <sashiko-outbox-206977@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-206977@kernel.org>
X-Stat-Signature: 4cbmh8cwugqq17xye8m1rw7x8f3u8i9i
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3BBA28000C
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796085326-953897
X-HE-Meta: U2FsdGVkX18OSkelSIhbh6/YLjWtHQeErz4gqOo94Np/XBMi/KHRmmbNMdp+NSoRpwDMv0QujcMRocDlLspOWlsWgu8+NKZegRa/bqjSYum7CGQe+bgaj2BxIe2zLgskaT4B6d3Uvt2DbjtPlXjn/FWWenI6iehXlDtF5UcsXiLvwewn32OMT817XXRzaZ+UHR4kPOexLF+oaAn1qN/kG12qDL2elSru0YQUGdy3BeGKc69dau9He5Aef5+D+4htogKaJYl+8zciijKpYHR8vH67XLvrWYW3uirBetWv6KDM6HyYx5uQY++brmQXi//s31uBTdB8x21yMM60RKFt22sjQiocQupJyTPwzFB7lRGjg8UlwLZ8N4I7QP+kv6mZXESkZJ+8/Yd7G3MnrAe29jvZv/HzQX3SXc3HxQ3e0BdUpKzWvZEUdM01Lv849xLR9soq7/Ij4qGRVS6XS3yFqFGbE6RyBr+/c4FazMLvUU/zjptXa9rHtlgL+AMViXjwiv2jGKrXR/HOii5HjOHqHKY+H5PlupwD+9kwmW+MvTem10j+th0CLp0rEZLJrF6ek71uohTFRe/7RsfYjg7JG9Zix7uZWRyZeqbQegb6KjComgvHcFhSlsC0J7A8/BOGRzxropJ0X49NchnsYWT705i4Nl1c90n/U0xqCDQm19lbFnn4QPJ9zE05DYiC7qe9gQdehXSJXjuWkp3G9G0EBf7Bc2ub/y2menAAr1iQoaBDIAhMMmiqX7uncnU7ba0uBSr6o5lOhzxlLuK/d9TvMy2hWxXzxgpZgLP/bTzyUfiNerSJ7D+KfaK12nuKn4WqWKatlvZ1XjpKp8I+vkepyQQ9IIjJ1slmg7ar8IsnwOY1d/3+o2lybG3jZfSO05BXRa8MhVCfBeaTd8Jtv6Vem1U6eensSvjBdk9y/Seuo4BjOzoE5YONB9EE9Bt0ZZIn9Ru9GBNUiIsLWKMDbXs
 M0+d93T4
 tasExiOBgG+JS4eDwrVG4YQzrM7lvaovpKsS2JEeNoRWsScjQZOUxcAs/KJN0+5k8RJ8VuyYSdltGG79UnG0qnM9U9fRbGf812Vflm9UZImEapzOoVMEweC5bqzmVxMk1eVNMoDEPEiD6Lk0OeNr2mM3grfrlRKkc4BM6LHdiUg/EwAb+zLJyrOlDCaDPWF2fyy+m2SrpdpjUyoFe94/AaOAR3gYoBH3Qystmyx9epN0EwfecBsN5rmRUfbqw2h9sQhgA8HVSfubyDbBvUjxOKShj8ec3+B1Tis+YpxbSXyhzrRP6V1YWPdGGBPvlB+0spVWpAkUK3XJpjArawnXDpgp9WfZCj3pm2ygu3O2NFMpveWuQEJ04I9JnI8wv7xtpDGNBfeKjBpvAbFrlhaqXsAVa/Cos5d9Z+Vmu05zpOBnCoEfodE+nqx10dEXesTI7wskKF/uebtTXoqtfGAh23UCBmKuGR9sWqyp8mE303EMsS+ngbcyFXFFNmuBJyP2leUA1HvUyX4FUO+9PvR5dr8k9kPGs4OwguZkUvtemDAIdZiDIOUr7uaLipg8xteGIT1GHPK9YLCe8JL0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 10, 2026 at 12:05:42PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: entry: missing __always_inline on !CONFIG_ARM64_SME stubs
>   in fpsimd.h
> --
> 
> commit ed5f3b4320afc347aa0402f3b75096047a676bff
> Author: Jisheng Zhang <jszhang@kernel.org>
> 
> arm64: entry: Always inline helpers used by non-instrumentable paths
> 
> This commit marks MTE, SME, CPU feature, and rescheduling helpers called
> from noinstr entry and exit paths as __always_inline, and updates the SME
> entry and exit helpers to use tif_test_bit(TIF_SME).
> 
> > diff --git a/arch/arm64/include/asm/fpsimd.h b/arch/arm64/include/asm/fpsimd.h
> > index a67d5774e6728..e7c881c1c1f79 100644
> > --- a/arch/arm64/include/asm/fpsimd.h
> > +++ b/arch/arm64/include/asm/fpsimd.h
> > @@ -749,17 +749,17 @@ void sme_enable_dvmsync(void);
> >  void sme_set_active(void);
> >  void sme_clear_active(void);
> >  
> > -static inline void sme_enter_from_user_mode(void)
> > +static __always_inline void sme_enter_from_user_mode(void)
> >  {
> >  	if (alternative_has_cap_unlikely(ARM64_WORKAROUND_4193714) &&
> > -	    test_thread_flag(TIF_SME))
> > +	    tif_test_bit(TIF_SME))
> >  		sme_clear_active();
> >  }
> >  
> > -static inline void sme_exit_to_user_mode(void)
> > +static __always_inline void sme_exit_to_user_mode(void)
> >  {
> >  	if (alternative_has_cap_unlikely(ARM64_WORKAROUND_4193714) &&
> > -	    test_thread_flag(TIF_SME))
> > +	    tif_test_bit(TIF_SME))
> >  		sme_set_active();
> >  }
> 
> [Severity: Low]
> Should the !CONFIG_ARM64_SME stubs for sme_enter_from_user_mode() and
> sme_exit_to_user_mode() in the #else branch below also use
> __always_inline, matching the !CONFIG_KASAN_HW_TAGS stubs updated in
> mte.h and mte-kasan.h?

Gentle ping? If maintainers prefer to fix this, kindly let me know,
though I don't this is an issue since the #else path is null code, every
compiler should inline it even with -Os

Thanks

