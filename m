Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FE35606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWCBbQfK
Received: by kanga.kvack.org (Postfix)
	id 3148D6B05B4; Wed,  9 Dec 2026 03:23:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EBDA6B05B5; Wed,  9 Dec 2026 03:23:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 202BC6B05B8; Wed,  9 Dec 2026 03:23:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D2DF6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:23:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 22B461C394E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:23:24 +0000 (UTC)
X-FDA: 85523755128.24.E171A66
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf13.hostedemail.com (Postfix) with ESMTP id 14C832000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:23:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qWCBbQfK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796804602;
	b=TgLpQPEp+tDYre1wyJkzvAx2/Wi9Ybw6v6ZzOx8SaTTxPH0EOox9m+puBNbDIwBbgKxkUG
	9dIkotif2XB4DcszBcK3KCV9x1VHrh3x/Ol6vwN3g9U0Qwqu7jh3hqzAzt0puGoH6cENhB
	A+oGgf2s1sW/cwaTVn1PEAC5erUOUR8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796804602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
	b=j/mITISVArvXA1rY1F7U6fBcgpGU0HFIDj29raqvS/MjTkjCXiQFcO/fWbIVbMDxLc+tUp
	BLPtZG2Q6+afHkQXRf6up0oI4VdxiRClKNgot0db8P+TxaJIYJcJvSb2yb9C6UHM5fgs9t
	lj1O8Fn5p/UHHvRjMggiL9SDP2SG+9k=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qWCBbQfK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d556c05dso22030616d6.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 00:23:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804601; cv=none;
        d=google.com; s=arc-20260327;
        b=gZfpG68KOJvsBjhwHUe09L09DryWy3j8B25g/dICUHJFdlwxV4+uMTqzEUe+zuyK6T
         I/a0gn8YfpC9MSHOAHNl4ewWYbXgDIaGb9VzzGyNGXk9fEdG/CcMoJ01r5pfESqe6Pwo
         LHJQlR+6sIPykI4+vnFSSgFrnSAqrDLfvxEvj8UtGA4WizBm11QgkwXZJU5Bgjm7TqIB
         G4t0iU4bkoNoS2xWnSgDN1ACABVurGElYa3gciajOFdB5pex1kgDjpUFX3J9CM5Kwh3R
         +chLgxqmVfrpZr98bBhDMVORhgzFk7hCJ/pZ2B4/H5h7FHPA2xcEapSy5hF+i9qGeVXW
         y88g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        fh=8w1Respve3aG1oSI9Tv9JAxVTBV8q6yjAk6+4tWsZMU=;
        b=d8L4bu7QQQIKmdfVDlUaV1hN23a49+xyttkw2PQiORuH2f5fgpyT/CB2eBHUR45Axi
         khWeWM/OfHBtiiih0rfZzjMdwcub5Kah1mF9eY0AcWbn3sWQakqzw2KNdOKBSCnFvGPs
         qwQPLasnCyTzNMUj6FIhk/u3FwcR5BJGcfLMT6pZ8wF0ihn172XpYlLSrl/9zZKquEJp
         wIHvu4C3UrUZiuCXFrhyEJCfUHWwT+N2XsNe1Nv+MNR8jT4OcC0c8MmH3w6qC26ei0Uy
         7nfBNasmc3fRu7C4ihJUZGV6jze2mDou1BlT6YRnK2k/hFmRwuFgovet7oaXAmKGwzfX
         sCwg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804601; x=1797409401; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        b=qWCBbQfKXPT3a15jnrWOgShSSTIGEVv9N5siqASmHsncfAPeu3i8Hu0ovwy0RsY5AK
         qhlt9dVeDTMtv7oX678nuvWKNuIJsarGA3GCL2RdTJwvacnTdt+SxbM9RsSyOBuZqip4
         zTZRQDpOLX/sMBbcRQIlMCYjKu0cOOigIodqt47WzongDZlNdAAkjbyzZwBGWjo7XoG9
         Sl5saPYvMS3e65f9m3h2pFukAYecd6q/jxQU1sQ9Ig88jrdrDqCUsx2RzN37B78JRNCE
         XtRmamjotxyjPY5aDbEbEyNLT5umebzlSntem43Hgs1qIV3lCgN6eZWxzvvL/5tgR5a0
         2UQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804601; x=1797409401;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        b=Fk83MC0CAYnrxipZDnymQwp1J+hg08vn1V2N39MeSw9a+CCBNu6C9bKy9SVLrbWt6C
         AF9KsHpSqrQjoANI0fAJpk76fKVdbquZpZVhovY9yFE8Wo1w7bV21O6wKN5fQ4F1woie
         +H1NRd9gFwU5G52NEoqNWgOKeApri2MsPlFiM3Pev1R/GbfTXEvjD9N7tUoWx7n7vizV
         6HB1/5niTN0OIneTY8PqPzORPt6KK5V/M5jfsuOG2PR0L5b2BLFlG/jDLi404Q6o812q
         p9jr8b/nfViaweUV0TeFC3hGLRnaZN8FzxSLJrco60hs8NGoF0uPAnbebXwf7/CsdJuf
         /Ssg==
X-Forwarded-Encrypted: i=1; AL+hErEK/QNwkogSuKgA0+7RSsYu+qyiljjrkmRNmwCRc9UwTuQjNlaS0y8v0gamhhZ68ceyATxnYA4U0w==@kvack.org
X-Gm-Message-State: AB4q+uGScht+Trzlr0oN4eexxcDNWl1M7mQR2XudN+e/DtTWUf/UAKqm
	2B5wkU/mReB/+yjDrh0JyTypOYLSpGG3vHEsdCnhq2xoPQskxKZRy9sRKks8jIrWK5U0vvtrb17
	dZBjIGjVJoPMbwkwaZkWWdFu6GKbI4lY=
X-Gm-Gg: AZFdTZc62t9dw3sQ5n1W6XYSV95m2fnNqB3jIcnzbRVeaj3zcyRXluxAZ8Eaew/Ql+W
	SSUpAxABtwamQfSkoII4PkI08JNOJXDGIIv8a298VJ9WLcnjg2FCv1VprJ5PiYr1MyAqKla46X2
	j9hhhy8e1oXpo6EYiuJTEHP4TIdwaUaf6zlGjDBSr0aPKC4rnD4E3lUplMjy31TybHw5zUH25Zj
	mWIj3amaXCfUJWMzA7XMeSKMcjSJu7JIiHTGk1YBctTNfJvfDM3sQ18nqpxJlyLrkXwAcfxJCJR
	UW0N5IKt1kXlz/Mgumn1usiqwq96rWYIFHX+5UAcKQOh4+7o9XeKapg5h+JOxmsG5IRNdltDVNh
	HdTqDRS7yijE7heLfZDGR2a6WMIxxlF3E0tnY
X-Received: by 2002:a05:6214:5c47:b0:921:8254:7a84 with SMTP id
 6a1803df08f44-923b49f4eebmr66080916d6.23.1796804601240; Wed, 09 Dec 2026
 00:23:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 08:23:20 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:21:55 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 00:19:23 -0800
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 03:19:14 -0500
In-Reply-To: <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
 <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com> <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
From: Lian Wang <lianux.mm@gmail.com>
Date: Wed, 9 Dec 2026 08:23:20 +0000
X-Gm-Features: Aa3M54qVmbytX6ZZwlvbBgOju6TBQTZFtlJsoc3jeAovXdkxx_j1h3F-tdrMW-8
Message-ID: <CAD1ZK4a7gun4xBRWJxZzy+AenygODivfJ4kb8_=V6rpnr9bPBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 14C832000F
X-Stat-Signature: kjmjprek8ix68kgezx7jpfrjd5d1ow3h
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796804601-318634
X-HE-Meta: U2FsdGVkX187QcEO650EeADkTONWhi9AGXLioqQBxxQRPQQbMuPOrAc65kmP20zNf6KH1AzGNPijnrGuixj9Za+xfkQBOMLFa46XeokNw1mL3stT4A8UKGILQQ9oZp7T4c0PIv9u+RhY3IXLnhRuG08b3QVSlRZoiLtU/Ve00EFQIWpFb7IolRh328sYfnaITcp/wFWl2tN2FjaQRXL3UsKhe0o2eNlSrp6TzVw7z1rANqbbdixq7aoJMt7RO5tzTru/BejS1zBoOCAqqfgfOCqzn/ddOtWQKmnzcHcJXlc7B2sjCvIrlCKqmE6nMnj7RgWuKW6rQBrZXISMhECCIaKhop05ZFyOitp6uh2wJAJn74Ak89a0IUqHl25qy3KTYB5pMczbuszfmd62vZSoX0sJGlhQALQT/kOdYKkFDdskmK521d9kIO1qrzmccXLfsx5n6Fc0YgQm7EV1uowKP0lvVNOZ5NdUCsDF+sUN1+4Krt+hgoB3xI4FLwr/m6JuzIw/ZjStW+IKJPfQvkqbBJk4Xq9DzawBUKwJmsv4HfLIh6wB3eabQ+tYssOpvDLHql4lPif2d43QJxkcFBN6zjKru+rgJf636arbMgqJqedfDvAFfYdHqax5dLaAJ/8i/HI55MCeNV+nzInGj+Bi86kxsOmw4Gi+M6KuVKklCEG9xKNunRRa47IbVItRoQKIkrKARbGIeVAKhYmeFR+qHWBdyJCrvcSXZvkre+4ytMYoZpbvW8DLgbzyZzad6BBVUZE7/WPm2xzsfTpKiGKc8GPAfpx6wrG5tm0nhuALuC36MbU1ZNpAT8I+gQzxiOaTyjLSmleAyEHoRb1N5ccvuyAJncliL7fcBNr0E9sHiDAdo5XAqhjDyKx1zC7djGPgY8805zdWHt6wGWm/gh9adt/cQvEbNmQjQ9s8c23/SB1YkGCDDFd6JB4higTGxW+TgHt7A8tmw+RFgqxd+7f
 K9bKdMtQ
 /Q/hajy5WfjQbMJM93TGXBsSg6jGhzRpopsgNy4t7du5iikL8dABefaNlK7tKLqo3MNokTQxdWBrua2eD8/lGsB2pmNuN1ge0DOsLjIjc2/RLJAg2Os1DepZvsaE21sBdPq0BDocXp5mWnd2auGfhhPfBNJ+y+WGkFUkcCLHUFN/+3NVLAqe9Ou328i9aBhPv3stbMwTJM3an98r6G9VwNAKxLtPDlrNa/Sf8v3Aht23fpgDOptQBXkYl5QJfOly8n4/+9Bc6Ra5kQ4PvgQUFo0PCRiPuB2NaS/NtJgy8E69ZjPdTSHLLpwA6/aVtRJpwEwySBYHmatsb5QSz161nh0IeOAVL+rdaJ6jRalbs7XVyN+3vyOatQ2jCYt823JE/fsfIJ4CGbQCTyyQBtNPl87R5TNGP/l4TnCVxU2fwIPhKBCPHnpn4Fy38XN1WrFhuuhF4I2h0boPTW8IizPk4WSSVj69r2UlmI7KggEhDDQjBQCcNPIaIKAp5HGliUzXwQe8vLdaIsPbOld0TxyRTp2BbAWVRnF65/Qydoj1oxpfmbuiKGjTaelrhur8wUc8q21EVCHNJrmUgbkNL5qp4/II9gIcYseS0EHAeSbF3UdpDhSAdgIWwiepLGSjMk3JK9Akcj/M0czRTG+Jrj1mToGcwSNQdTVdlG9ou1yS+9ulGz48raDoiwuxnUXfI/CrTdEDgR2jgNyT2OpMx54pWNKP1vvsiqxCJHYM3k08N0c6Z2o6+KogHYprpLDMW6lR1c399
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

> That would give us a minimal base from which to collaborate, and then
> we can add:

Thanks for laying this out. The watermark check, cgroup allowlist and
PID-based OOM handler make sense to me as a starting point. We'd be
happy to help review and test all three as the next revision comes
together.

We'd also like to work with you on the follow-up patches. For victim
selection, we can use our mix of batch and latency-sensitive jobs to
try out policies based on memory use, oom_score_adj, age and NUMA
locality. We can also help implement and test batched kills to get back
above the watermark, a better estimate of free memory than NR_FREE_PAGES,
and a polling interval that adapts to memory pressure.

> 5. The constraint you mentioned about keeping the OOM within a selected cgroup
> 6. The test you offered

I'll start on these two this weekend, using your v4 series as the base.
I'll prototype the cgroup constraint and write a selftest that checks
the sibling's tasks survive if the selected batch task exits or moves
into that sibling before the OOM is handled. I'll share the code and
test results here so we can work through the details together.

Thanks,
Lian Wang

