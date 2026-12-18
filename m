Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF35E60A2600
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lemfQyBY
Received: by kanga.kvack.org (Postfix)
	id 537756B0772; Thu, 17 Dec 2026 21:24:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50EE16B0773; Thu, 17 Dec 2026 21:24:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 424976B0774; Thu, 17 Dec 2026 21:24:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CA376B0772
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:24:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E48C80571
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:24:19 +0000 (UTC)
X-FDA: 85555509438.12.AB42F89
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	by imf24.hostedemail.com (Postfix) with ESMTP id 73DF7180014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:24:17 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lemfQyBY;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797560657;
	b=H88OKo/R+9VlGp5/qVRdGuRYqXo9X4qC9XBdl1WfeTZWvC/571ykj9E+dEDt/AH/xe2cis
	c4hkspNWtStPh/W+BqlH4/kTV7y2k2h9GO1BINVCntUWCaotHoDoWSpan4ENAtDd4kCxB8
	DABjsjbzRF3J0tBjJQk4znmGMe8xBNk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
	b=ECvAxYDJdHVDdzLp6zqenCZPoFQacwzHpsw0eZNSpixNf0I6TJ6CmKeitdfd/8Bnx3o13w
	0/PV1vNRhyPgMr8Fb24yy990hDPtgVpplnHgxdfXseX516peJFtSEYwt/HYIoqJm062s6W
	S1jtUiqSH57xUozagAL1SpF/gAPCQtI=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lemfQyBY;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so244408466b.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:24:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797560656; cv=none;
        d=google.com; s=arc-20260327;
        b=erpuLpgJH1hzk8LOPrUFjGZIl78Ti/xEVKw8Vx872EvvlM/zN4FXvvBXbgMIh7xgfn
         1QuMHRL9XU5tcu0RffaATYWRxnNXVv3WCWotJudf/xOQx6Si8OMffCsUVVsNnpAk1tp/
         jm5UbV1Tvke/36DeF6soNIDvhu2nVUGGClUVP/mbzT1Nmom9n8tDT4W1lCOL6JSLY3ex
         qXpaIKO0XwHrFz4yl5Ry/FqRPXoywIeneuVBTzr/CQFyv637anN4gxGSzsMWxdgJPR53
         dvfO2zO/+M9MORV6bB2Ujb4h4omw9CuXctGVtsxIPDLe8lc3x2vNGAwBxTRyblKyFtBQ
         W0HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        fh=PDbNHcvBJCsZ/0P3CB0+A3oameyfU/l+bnlg5b+Vp1w=;
        b=E3CJLAqcW7bGiUwDk3v5+J2lGuqZcc4bIb1Uqev3nQU4qbMNiXEC/2XFpKC2vXcfOt
         +9gcWyoslokUQ/Kz60f9jiHRT7KNqmPTLAlMaE5bwQyqa8QxG7ZpQYLaVN28PY7tgklK
         0cH8YjCvT61YzgBvHBYuSxBhlHPvOls3U6GiO4eED4aWR9rz/+lQ2YeIwbW3WvNbZ34M
         VbnA3dW+tmgfgecHHvM+EY4NDFa+66bLvJnN1b4kWJ0nu9lpvhUndgymyxRSNZGOphpa
         2i9ZorXQAxvPNt7gMyivSEzaPenn7RMeCtXL3NWIE6r4bC0tQN8v9WThwxjyILF2ukB2
         L5/w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560656; x=1798165456; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        b=lemfQyBYZKm06Znkqhn4RJwgA670AnZj43qXuTyBIFBEkkT/QEwIWkNQqrxZeUBwxg
         a3PVhinUsIO5JPZZvO9qH4gNRXy9excTHV2NFzSMHI+2tX0dHWoLSKNaBqh99PuUxYHw
         ZpIYs+Wmyal0HlogXfhp4uxyQR8yt3uQyNeGCs61l71yOizQEZpRCnOzzWC3sr1pknjy
         pU19ZZJqZUh2zY1TbMMDeAR9qmdAwWK1mC0+B555VzXac/02GKlZ6XM77VR8Z33+5Iok
         EKI11hKWAy2uQQHY+IIlYG7bisB7N4NH6+3xLgu/urBI0r8upz+IguvhT7XY8Ijw9GCm
         8I+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560656; x=1798165456;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        b=sHTKa05S1Gm3HdX/masMo+iStK9yRqDXWpmALlYbDGFmVtKvKODlFkrBGMYKsx02Zs
         Q4qk2v14ut6Ve9nP0E/cvRHihe7y8q7HeJ8XVaOC1UWi/ysiWeytWwvtVigVgI1yf9lD
         BWWIsgzyJlJdqZ2Z7wlyyyxNEhuo/lvkrQcXTRz5Tru51QagvrbxCvE7Lukb+2jFYOlz
         KKwjD9Q4Gi2AKPtLDAEIqrshv8e7Lveajb4xdCQfcMOre++s6Yc4snHTNVCVCgZ202E2
         UYE5Z5vIVaqy3isWT+YzBE8MHu3GzMgGJmffx6Zt2E8lqMe831uDh3BuiCdOmhPam8ev
         HrXA==
X-Forwarded-Encrypted: i=1; AL+hErG/+CEs4yCZ1erWwNHH2yQSE+EdX6M5ghNNTYaidjLF3ZCHWm4hNtTauKWpnDOGeMq78WUFZ0kxvw==@kvack.org
X-Gm-Message-State: AB4q+uF2ogELFA4pDLnJ4WYIzR8Z/eI3OOKOc0Ga02MKPlznNZket1Bw
	w4C5POKOs9KHlEKMo3oRJ4DZKlFF/jG+/QVcr4+8U9fC+MqDwAuf74B/Xhdi2AUVspI/wlIvNMy
	LlQHPYqN2uhUpMYpN0yZjxuf94WNT9Zc=
X-Gm-Gg: AZFdTZcKejogAUTdg7bsBgMQ3lMRooorYF78WrTtorxV8m0jMZlu3L5Fs7ZxLsiPAUi
	hJGk9SXzPHCATAwGI8gP6h6oJ7JUXpiuS0YUw6wrZDaiH7I7CGaoFD/hTEsWAd3VV/fixLu0kBS
	b4nJPqCrEQgJ08BF/YGjHUybn1aaGGkDuB7dVurTson/TPr2AOmaGgyUXOlaNsoV/2ufjSFm2L5
	wdKFoIzF0zTcu6qe4IsLyUsqnPvFxAFki5gm3aR6Cu1ahnOwPJa7Xdkk6Q/ENEKe5tHopKb/buq
	ZPRFdn+Qsty6pVuP19wAO+xHkWU13zthaEPIDB8QHw25ZGOxytSx7kxXc8dQi2Sw7rbQpDQSAHY
	CPVi+zbya/KpA0fc//FtVXZet7RcWqBfAtPTND9e2OkEkVi65PlNxrhmbKg==
X-Received: by 2002:a05:6938:e052:20b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c56a3dda5a7mr182557766b.29.1797560655499; Thu, 17 Dec 2026
 18:24:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com> <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
In-Reply-To: <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
From: zou cao <zoucaox@gmail.com>
Date: Fri, 18 Dec 2026 10:24:04 +0800
X-Gm-Features: Aa3M54oqKEd98N7XZ12yPHSzqwiwakDIDRR02uN9UEzcqPm2bLtbC6oXyYYHSuU
Message-ID: <CAMhuB339i5QhOybDh6NasBXz0b4MZAjsL_ecqw0dtKp-=Bh1cw@mail.gmail.com>
Subject: Re: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	Olice Zou <olicezou@tencent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 73DF7180014
X-Stat-Signature: 4por5c5sd5wrwbjo87wjq93ao4iieeer
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797560657-149552
X-HE-Meta: U2FsdGVkX1+GROkGA7qUAza/AZiX3PAgN2Ld7hSdV2oAj0nB8qDDFgxTbVy3+0HksAoD1wjAUtSc/zJatIMLc5uxVbK+Qz08uuBCbGIbuPaf8mI7t3cLmJ0zyIk7vuT0NcuVEPBuQyVive9FubMmM2VjVJs55NpV0WuYqh86AsacJDP9jRieDHudOPQPAiuexCrBMEeg9/0m0FKVQGuipSeWadCHFvAn/Fulft1mQvSDhBx8IPnTM6r9ItUSok3SL8tdMiqxr/Avm5PND6l9T+vuSlZenvry05JUo6La/h0mxqslKd0DsuYATV74ZNT3BsOsUSTGRlXASuJMCiIVHj/Tdtr4cZ7iVEE8V6q0LDa6P8R1EqC9diZJWHMBf0pnLvzrvWkqduqWWIiPvv6pAZT70HHWc5MrpDYPJz7vV5NfIOvI40sugCijSA5AARoG1rpxkc2d85SXoBF7g4HnmQxM/4IEZDkyT0yVqUd06EO+709pnuokW4RRt0XGVPqs9wukkxiQ4aJNfGyaPgODhJSV+5at09CWLYdYNqj3W0sGE1zWirGKXt2IcqgOSedljy1vXgXkm9C8dDtC5CURW+fDqyP90X4UQ6C8RaQAjKV7+n4jOexDF+JkO+ZGm2UKhLyrcDr0v+R5RmWTlVU2IWoNGJZgY+KxpSS+AbXnRbZ5dlWcXVAJS/bEicyHwPPSYces4zCD4bmtLMxtEwD9i6Mx0G6Iv1mTe3uvZUowUpE4fa8sA76RyeXMVmoOQ9drHoxNyJdDPrPQQeD/kfY1kwV0bDplMko2M6W7Q/HQgJ/VGVh8s5I6WO7xM+AcqWqF6gnzrjYw9D6qzzSp9BuUALbw8GiLKB4Cc7glF3Tj6SqaRjJv86QJV+1vGiS/6xEws5lwAtyrXYywdIGqGQZLF/Sf5IeImJjy+kQpex8Y0SxTQxWOS15STyXSRmUhLiMr//QllaIsTgTKz3fCknR
 czrOnweA
 ekA0LYmd/NfkNswN3s08Fh6aZfgcQs4boyMfXzKqf1eXxI7UgDcAc3o355evkeBIRkVLRAfcGSGZmHVt5qeBG82gqxEhrzlmLJiWwPjxsAvF6ImTw74mM8g5JM2t3HhgC0sAx+JzZiL6BEwkIlCnv2G015gE1IK2HsN/28sylmtjFq4b5w7C89FUwFEclR5bL4zdjUVikGStZKqPE4fhtKpOsYNHYJb/ARUXiYb1xKylS2UIEnQ+JrNd7euz4qEKNJM9yc1Izo/YZlZbo9T5/vpLx18TurmfJeB/kBt7cITWx5Hh3SHv1fZ//RIXRz4EkLk8qYr5oVDmbkfMJBvY73HFnDD0wUCRTqIxYmqTXFiqvsVYB5eX2OCFd88sYSePPK4sQeRIKWGTIIh4wGC+r/Vxd6VgdHFrm0mXuQxNDKrapMHrhSng3LZxeao4kTaW676rKEoaX14KvicPN271liUffV/RU0ypKxmI/hs4ebY6RrG0cCzyfNaqlgouYGCN+vIEeHBXPKgtfmLoMz1uMps4BpNlNAEFF4JusCFGfvp74lLnmrj/2O9DDePRacVGoc5ec8ykH78Mu06RAEHgtrXT2ghMPgIbNVGQNTTQ6NS4xamvwzMYWFYR1TTxk0mXOi77aSB0v8Gt113UEz09D95H8hzw449qRjnuDIRtR8ObYZNc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apologies for not having done more rigorous environment testing beforehand.
The reason I sent this as an RFC =E2=80=94 rather than a patch for merging =
=E2=80=94
is precisely because the change is large. My intent was to start a
technical discussion. The core idea is that huge memory (THP) might
benefit from a "reserve early, allocate late" path, which I believe
could improve overall huge memory utilization. What I mainly want to
discuss here is the feasibility of this technical direction, not a
finished implementation.
As for my not being a long-time contributor to MM, I don't think that
should affect whether the idea itself gets considered. I don't care
about attribution =E2=80=94 the final commit doesn't need to carry my name.
What I do hope is that huge memory can get one more new direction to
explore.
Thanks.

David Hildenbrand (Arm) <david@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8817=E6=97=A5=E5=91=A8=E5=9B=9B 21:14=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/17/26 13:17, Olice Zou wrote:
> > This patchset implements early allocation of 2M huge pages with deferre=
d
> > promotion. It was motivated by vLLM workloads where large amounts of me=
mory
> > get pinned, leading to severe memory fragmentation and eventually OOM. =
To
> > address this problem, the following approach is taken:
> >
> > 1. Aggregate huge pages early, instead of waiting until the khugepaged
> >    conditions are met and then doing migration. When all 4K pages on th=
e
> >    machine are heavily consumed, khugepaged can no longer allocate 2M h=
uge
> >    pages.
> > 2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
> >    broadcasts, while still guaranteeing TLB coherency across multiple C=
PUs.
> > 3. When the machine is short on huge pages, perform a huge split after
> >    memory shrink to reduce intra-page fragmentation.
> > 4. Compact multiple partial huge pages that are in a half-filled state =
to
> >    free up 2M huge pages (TODO).
> >
> > Real-world test results in production:
> > 1. The supply rate of 2M huge pages increased by 30%.
> > 2. Machine-wide memory fragmentation dropped by 50%.
> >
> > Core implementation:
> >
> >     write(0x200000, 0, 14)
> >            |
> >            V
> >       ------------
> >       | pmd none | ---> partial fault -> 1. allocate pmd with partial f=
lag
> >       ------------                       2. allocate huge folio
> >            |                             3. set pte0 with swap partial =
and
> >            V                                map folio index 0 page
> >       other fault
> >     -------------------------------------
> >     |pte0 swap| null | null | ... | null| <=3D  512 ptes
> >     -------------------------------------
> >                   |   page fault in index 2
> >                   V   folio_page()
> >     ------------------------------------
> >     |pte0 swap| null | pte | ... | null|  <=3D  partial folio fault map
> >     ------------------------------------
> >                   |   page fault in index 2
> >                   V   map the offset page by folio_page(folio, index);
> >     ------------------------------------
> >     |pte0|pte1|pte2||pte3| ... | pte511| <=3D  512 pages of huge folio =
mapped
> >     ------------------------------------
> >                   |
> >                   V  later it will be lazy transferred into a huge pmd
> >                 ----------
> >                 |huge pmd|
> >                 ----------
> >
> > Olice Zou (5):
> >   mm: thp: add PARTIAL_THP base operation and configuration
> >   mm:thp:partial: add partial large folio fault and partial huge pmd
> >     transfer
> >   mm:thp:partial: support transfer huge pmd
> >   mm: thp: partial: support deferr split partial huge
> >   mm: thp: partial: fixed some pte leaks of partial folio
> >
> > arch/x86/include/asm/pgalloc.h       |  18 +
> >  arch/x86/include/asm/pgtable.h       |  21 +
> >  arch/x86/include/asm/pgtable_types.h |   5 +
> >  include/linux/huge_mm.h              |  31 ++
> >  include/linux/page-flags.h           |  16 +
> >  include/linux/rmap.h                 |   8 +
> >  include/linux/swap.h                 |  10 +-
> >  include/linux/swapops.h              |  20 +
> >  include/trace/events/mmflags.h       |   9 +-
> >  mm/Kconfig                           |  17 +
> >  mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
> >  mm/madvise.c                         |  14 +
> >  mm/memory.c                          | 113 ++++
> >  mm/mremap.c                          |  11 +
> >  mm/rmap.c                            |  74 ++-
> >  15 files changed, 1127 insertions(+), 4 deletions(-)
>
> Hi,
>
> please explain to me why THP maintainers and reviewers should dedicate ev=
en a
> second in these busy times in looking a hacked up, way to big RFC impleme=
ntation
> from some random person that never contributed to MM before?
>
> Especially just before a well earned break?
>
> You are correct, it doesn't make any sense.
>
> So happy holidays and /me marks thread as read.
>
> --
> Cheers,
>
> David

