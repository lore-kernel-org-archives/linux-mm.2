Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2BCF606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P8k/9oT+
Received: by kanga.kvack.org (Postfix)
	id 001D96B05B2; Tue,  1 Dec 2026 00:18:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF4A16B05B3; Tue,  1 Dec 2026 00:18:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E316D6B05B4; Tue,  1 Dec 2026 00:18:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B212D6B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:18:45 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2AB9F120D05
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:18:45 +0000 (UTC)
X-FDA: 85494259410.16.7E37264
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4CB4020005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:18:43 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="P8k/9oT+";
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796102323;
	b=fKc7IxOsGjO+DzWkqbnCvCT3yAHlPzUCEO9naIIL/poCiotbDHUEfnS9/x0Mx7Sf/KD5lm
	gxOZL28TAljBQjW/bbBrASj/+aQSLdCElA9/FceXBCJsiaaHj4uFJPIbQcdGiXnu8/iTmu
	b9ac3xg3hfijfuHZOMqqF6EtsTYIVsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796102323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=noDYXLw4/OgRuta8mOLD8kSfTzVzfQXs4Wb0Utma8s4=;
	b=0CYhrX6V2XKKtzvd1Gllc5sih24WPb8rzyjQA6ZvxF/MClY9mUlimya2oG+KAN8WYqaQgn
	FYvqNFCKzE+V//5GETglArVz1/9hYAgf8pEyC8N7bVzw3y45kEzhz5n/to7IMy9/sLztxb
	TAxKA0qRIAmPVSn7n1jK0qEAqnv4aRs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="P8k/9oT+";
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so5422071b3a.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796102322; x=1796707122; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=noDYXLw4/OgRuta8mOLD8kSfTzVzfQXs4Wb0Utma8s4=;
        b=P8k/9oT+uRd8ygcpzMWHs8eGOnTML0SqgSNpLA/R5/wIGWWbvZgtWJRRwTQzSlEqhY
         g+pJ/zb+I6IYfX70RSv1sv+I3qIKEnBRgxYepPgm640OqZp181zx2d4d7Fq3hUitPtMJ
         B8crHO71P1ZyB43xNoJ/CQxF/r1dVoLryLNAg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102322; x=1796707122;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noDYXLw4/OgRuta8mOLD8kSfTzVzfQXs4Wb0Utma8s4=;
        b=bgYQ5h5R2RBDfUy+aX/LFC8mgCbFyocTmIFVbf8p6omXm6cKbJYBfSjqnYeXUI97vA
         KTmyCHislTEtrKO4tnW3BFOHR8sE59QqAW0uJA2agbDfeR4kAhHCebffY7o3yVsVFDnr
         Y7snISUA2F27COOyqB19z0n3r56M3ZIfdKO/3ShcpHty7BTTJjPCEAk3cXXmzuCMMg+8
         GvNPgLQjsaIOO9cabf/lEkVtP65FTtXnc6h1CA228OwHJ+O/ypq/SCW9dfeS94ES6cOk
         Dnss1GkBvr+WslLRUYEqcraeo/dNT0V7vssHlfRiA7Ct4f/x8AihiSnL3Xhyo5wf8Hux
         T72w==
X-Forwarded-Encrypted: i=1; AL+hErG3veqZXrPzxQuYx+Uzd18o0XZJDBrmcD2uxOgp+cZ6oW3mVJVCwMcgi70XQxGQfFxyaVAipRyxvg==@kvack.org
X-Gm-Message-State: APuU4Z9QK4mWklsIb12iHg9VVoJ4gUNlFmbA5RySJos/ty05Sob6cZHv
	27E4ll39UXHcBHPEzzwFMYtujGZyr/I9FVIA5bBY74izmLzaoh9lYObI58APC1wxWA==
X-Gm-Gg: AZFdTZccaEhIj19+U3vS8vP96x9iVUrgd3PQ4sRf0hjuUnXk5u3nYcxRJvv0Dhbf0Al
	Zo2P2ZW6MGYJjOjaMtwmt0LOFmEC/XKypqZgPAlF1/glfas6ckyvZeoJ2EnSiwSY5btwx/Klb+m
	T0Zas0mvV3YOLMqQWUVzv+gJSEYbIWfoFDqvVAkUXxZqVYvBzzLI9cXPKulNc3yG3l65bxGeiwH
	N7AyPyuZiVdiMhu+5W49x+UwCCuwfwf4Fuh9sNYj9elPfV9wGM1mwi0p2tk3SvAI+cqgFYSzsEE
	xMu00cSfGtI35dpuiAIK5yUVO9ZiLvcA1Q1C46rAFG9hDpxoSChqETTI6PChAXmV7LSE7Z0KuvZ
	pn1wAjVkpj9wXz+TAeN0XAiU0RkSe6ZGxa0I5QD/h/1f37H18OE+ssydWN8sbJaq9PARkxAgV11
	myp/tGG8r8b4PyKiWYWLMscz9a7F7YY7z3lQ76Ucw9yyp4R5uu/DiSc+bPWdAooC0ulRmLbR7Wg
	y3hgvtxYDNXNFVnep7BpKI6Y98syGCMlCd+ymqpf++307nrZU4n+tG+wNmdp3jNH2PQprAFtogO
	SI3Ewi6Tpa4jZAYbOqQPQyBzf36qLAfZ4Wqkxupz+xjPLvWZDfrRd9LwT25Titxlm2Zh
X-Received: by 2002:a05:6a20:4308:b0:3eb:b2ce:7b4f with SMTP id adf61e73a8af0-4014c34fdfemr42030192637.68.1796102321831;
        Mon, 30 Nov 2026 21:18:41 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm19642117a12.3.2026.11.30.21.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:18:41 -0800 (PST)
Date: Tue, 1 Dec 2026 14:18:37 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Jenhao Chen <jenhaochen@google.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, minchan@google.com, liumartin@google.com, 
	benwei@google.com
Subject: Re: [PATCH] mm/zsmalloc: inline obj_malloc() and obj_free()
Message-ID: <aw5YY-eCSn94l3QW@google.com>
References: <20261030121700.260975-1-jenhaochen@google.com>
 <auwR7gnuLsF0lpmG@google.com>
 <20261105103947.7521-1-jenhaochen@google.com>
 <auxjJapQ4j8518aH@google.com>
 <20261106011233.3270937-1-jenhaochen@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106011233.3270937-1-jenhaochen@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 4CB4020005
X-Stat-Signature: t9ii1tho34my46pxq3jo67wi9k94aa78
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796102323-673080
X-HE-Meta: U2FsdGVkX1/eG/+a4q3yXiRKukPfnaq074FW8JZezSIuTDXr7lFoBAxcDIQJm5rkyqODDJfT189QTpnvoMxh4mRntFRfJeF0Mz/3R+XWar/yStvC+2Mo0cScWQ6TGMZsoHLi289x4DRS9wSthcCznztZsdgtyti9Y0YNNQB2xMKc9UKjT4+EaVsY7QWd7bbsq9O9QXE2gxjb1ZLUksl39w/nUwv33CZtwpe+tkuGcAr2ClvfdK6VyttMNl/aoli4nTnWf5Sxm/Nn74tOMXi3Xzo0/SDZLdgY8hxfQBdXs0OQnkNa/qAd/GrCXjD6fh57fAaFHt2oVsnVlE3vVxEtlM2lP4CdT9LjJ5K3MoMIQyOIO+slmLt1O42OCSSpuX6DMdUWSLuvwA/fB0vdt39pWcx1aUZYXf+Xkq/A7bFXsGHn9ChiUx26jCThhzvIAW65CSRqUsQKVyAjwTZNzVHRetfUXE+7OzLQs+PCN/4Bc6AqNoOf6JFuVkMwpYta657cUDatmC/2K3m4ZoMf3jIjfxtFue1PnSYnDMhBli/5nolIzaayuS0bcH3LzSisBK/b3Ni4oWSqf/Ir96SREGKaAivk98mKtSchuT6Q2QxglCaj2bxoITpGhmIhE/2n+KemLmKKxL91oNzcUNX3x4eMWzgF9gDLqDKnFDJ5+NVaDnITANhIdCg1ELO/Ngu6CpSM3GVnt/7fve+p0D5M9+AA5Mh/1gArQqC2qNRDvffyR+QaAjLw6NplyJ750PeK9CFWG3hjdCAvVtwKMYviRCVeHy/BEbokr4sF60tBeuJHGtdu+rNu9qRQwkF2rF5+2JXPaBw265NcSl6OO2hvY5a/848DDw8fPQhWXWrWp/IZn0V3OXEThmuVtoOPSWJj+Z3o0R/59hb10rkOYEc2PzxBY6z14GWGX3I7JTR4U84q2Tq9Dl2UDmOMWfR6iDVi8s772kEWcID7oVOmiTuiIPE
 S9xrNVpc
 RmiroeP/CJ9Ag9SYXWrAq6hSF3GW5e9tYdkt41htnpdkGgStwLdQeVTVylF82MDEw/kj1ujBIsuxCUdj+5yF2YeOxYplYSHqDR1a4trVNGAnNmoM2WjcR5s+wqhGvg9u1edxY/SRsMWBx2BbpryHxHa0wI5IB+f4/cA/klJaLbW7cNLlCrJY+H0/QZaryR4o4Ji5EblUOEWU0FAJbAjD+mbgqt0jgwy4YSZkC7qwpo2S0d1DGO6D5Z3Ww532ki6sM0qipYjVe8SBSMnw2KCS7XLABustoYOpAELh7Aw8mIatSeNfxivdhbwkMtuRYL/QDzB3F9Fol3YB4txHpruqusq0un5FypT4jxld9zZM8IuAyttwIQMjfg4fS5Tv2VCan5WT9yM0hWzzbDl9EpJ60GB2xqvjnjSZgUaQUk648TrND1Uu8eDnMvIPe/fu0UtEuV7+ZkwuEwZ4rqQVdJCGvWWFyPsFiWmv8BooiTkv2PVfL965hQlH43UT16PZvCntrzehgsm8NpZU9TmVDoosaxxgIw7AaJcsCRQcrNZ/dzk6Dw4N6zl4HVoZBSeCBQ+COGZg92u4mq/GKoGbXeEvGYSgaoe9oTOCdC2vE2gv3UiO9lcF3mW0dHFNe9ReokYtDlnUqUwkgjpFBaY7SAcQTWckmYZYwwRAD6MII
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/11/06 01:12), Jenhao Chen wrote:
> On (26/11/05 20:09), Sergey Senozhatsky wrote:
> > >    If we also mark obj_write() __always_inline alongside obj_malloc()
> > >    and obj_free() (with noinline on alloc_zspage()), the compiler CSEs
> > >    those redundant operations across the fast path:
> > >    - arm64 (Clang 22): -31.3 (-O2, -4.0%) / -34.7 (-O2 + AUTOFDO, -4.5%)
> > >      retired instructions per zs_store() + zs_free() pair (vs. -8.4 for
> > >      obj_malloc() alone), shrinking zs_store() under AUTOFDO from
> > >      3,144 B to 2,448 B (-22%).
> > >    - x86_64 (Clang 22): -26.6 (-O2) / -31.8 (-O2 + AUTOFDO) retired
> > >      instructions per pair (~4.0-4.5% latency reduction).
> > >    - x86_64 (GCC 15 -O2): -37.1 retired instructions (-5.1%) and -5.3%
> > >      latency (-5.5% cycles) per pair, while keeping zs_store() slightly
> > >      smaller (1,997 B -> 1,943 B).
> > 
> > Great, I'd love to see that in v2 commit message.
> > 
> > > Would you prefer that I send v2 rebased on top of [1] (including
> > > __always_inline on obj_write()), or send v2 against current mm-new
> > > first?
> > 
> > If it doesn't trouble you too much, can we finalize [1] first so then
> > you can send your patch atop of it?  I can ping you when [1] is done.
> 
> Sounds good to me -- no trouble at all. Let's finalize [1] first, and
> I'll send v2 on top of it (with __always_inline on obj_write() and the
> benchmark numbers in the commit message) once [1] is ready. Thanks for
> offering to ping!

So I think we stabilized all the zsmalloc patches, should be in
linux-next by now.

