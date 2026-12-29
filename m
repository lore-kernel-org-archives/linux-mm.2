Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8D11606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uYcT68bP
Received: by kanga.kvack.org (Postfix)
	id 375226B05B2; Tue, 29 Dec 2026 01:11:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FF836B05B4; Tue, 29 Dec 2026 01:11:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1ECAA6B05B6; Tue, 29 Dec 2026 01:11:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EFFB26B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:11:55 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5EAA3A088D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:11:55 +0000 (UTC)
X-FDA: 85595999790.15.71F6AB3
Received: from out-249.mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	by imf12.hostedemail.com (Postfix) with ESMTP id 17C7E40011
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:11:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uYcT68bP;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.249 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798524713;
	b=vufb2fbyU+Wk9SKSPDfLORIKiF2e5ySJwxNT9p+DgJW5HuQbYiHWVvnKzIzjleFgKb/SHW
	tVphplWfctCR7LLsC0MA51B/wbo+IT80Of+Dia8R7w4V4Fa1Btmn7rWP7D0EwIgO/fGc5N
	CxCE7jRqQOTAw6lwT6AoBhTW3G6ZI9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798524713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2fUb7NN44YBT9jXGuLBPpXFXYws/6Uk9yGsiqDQAoNw=;
	b=TN+pzNKkL77t71n5ktuZF7oYSu0DkK29SbSVDRjB7h+4sKYn/BEx+Nk+rxzhjGzVCDymQd
	oQ93q8iFXaSoFSx1NqyB1XFmKrVvk7uNxcXIUFl2svbheQ9PfMbaUsVZBvdBW3NKn7qxvg
	YJoYVHX/drxCmAPlJrL4LmKTYkaCs+s=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uYcT68bP;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.249 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=a1kcTugPB2d7J38X5X+H1+orBEU3UrdOTTNkzoexve4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524710; v=1; x=1799129510;
 b=uYcT68bP9tKCnaoZLCMtmZSFPT8U2OXuqRoiMHqiPUkeJkswwHVSycBjflw7i1sTwoD5p3zH
 5LQDKlIoa1PdPzQlFSwvcW1Bjq7a2Oeko7Kk1vHDwdN5hkPbVozoKq8CCpRnRNKKfTYmGxuPEqD
 wChpjUUKvJ8j2VRtDTUwePUo=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 6c13ed334cc77a4a;
	Tue, 29 Dec 2026 06:11:50 +0000
X-Mizu-Trace-ID: 6c13ed334cc77a4a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 14:11:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org,
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, liam@infradead.org,
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
	riel@surriel.com, harry@kernel.org, jannh@google.com,
	lance.yang@linux.dev, hannes@cmpxchg.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH v6 1/4] mm/mglru: add MM_WALK_EMPTY stats and tracepoint
Message-ID: <azNPIk0xq5F5ZhRs@fedora>
References: <20261127061630.11290-1-baoquan.he@linux.dev>
 <20261127061630.11290-2-baoquan.he@linux.dev>
 <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: josbkohuneiq9ygyqkmnjjaayjzpwjcu
X-Rspamd-Queue-Id: 17C7E40011
X-HE-Tag: 1798524712-603610
X-HE-Meta: U2FsdGVkX1/HWxlRvULgqJYr9A0riVYboiufcrOeGxC6QJHGbq0zTsXwOyMfo3Vqg17J8fcwPgWoHFoq8qYmAYW9NEcl7rtvQeGzpnDzo8e8TE0msDygZxUvb/mmWtk46vUM79LygiLikNx9KmPn6ITR38UwOERR3iO1Xcj7OBARZFKr9VwDcOAZdfzkFWXLlmDXtxiQiB1Q8BHdLGtO2kJtookQ1Mb0FuHscPflJDfR7wRd0C16tg7wXZ3eALh4c8XinKBZHCX8tPo5SosYbyLNrWLS6m2MRFUoC2OKg6LpjkRVshDjbI6dGXZa9g8+IhjRd6WahazrT5mdG06QYNA4HROL7Q+iXBfCTO6LFghFjGlpt5BAOFoX8ALZQxo5XBUGtyTYQLv/T1ZfRhhRvN7WESf2nW3VYD81RP3ueYxAuXEDRg6AqKRyIuxJ67kMVAYJk64n5GdcKJRNEV6EohOZfGyhlQg4GH5rE1A1WvR4hT0YpSEdb/MiQ/Nc9nTpZnT6T8UTYwmXqatnCthYaJerN7ezhwiI0Wz6i9lFtwVv9vOHeWJ0iKQx/rwkW3pBTpQXkJzcIeVT1Uc/OLUelPAQj9vMfoyQ3R3g939ScPjHHES8Cl5eg3ccrTHJJkR8Pu7jJv61JfYANPguLHPLqJ/+fwDeT0TT5kFC8BYV/fbums0EykLAkRDcilu+k5TOE4+EBItiU6j5vspsKM1sFOjtcwlsMbZldeTOp7DrlyW/wTZ7EZtd11UcsUlQt3IgjPy1kDiBOsa4/L5mm7A+gpkYJtP4+v+T18UcVO9oGt17uxWopp/ajOp1MTQlroLdKl3yOfyPmO10hiIluYPSuThR7PGBsEpAZRJgixBH4FyIsIg+WpkuZ/VHhTW+m8FrO8P21XtE4OFOb8XxnxjgfdXL6SrIwRlFfeZV/K8ihP1j0Uz+VefNVWSI4AoCQAz7YWeS300tWRvRPR2BdTs
 npdT3Tht
 pjcPrBrrjjEyw43/2LKc3Z90q+N+nSKozvqcYPHdAA2ryN5ZKBhAB80CVEHT7QXf8exxaHbEhDTE6ZATAHgoHs5MOFY4XcrOA26Uo6L3GUOpbOAgqjfgNaVC4U8nRFFIxSo/D9E+Hdvfub/VLiYtZKPOXUTFA7COy0K0SMYB9Owy5GBagHoMjVsnK2Rip6anPqJrvfyC6aH9B2cqqFlrQlVojrdPqSY/TbpGqkDQQTFnjK2ifJH8gTPt2Tu6k/Ki2St1qqxH+Vnre9uk+/8HOvw7Ah2Go1PJUXGY1TF14tXYbJrVmoiRIHUO10aYO2Tvxlykk+4vqjDeWnmgq7N32vlerq5PWbU8ZG1Var7mYYNlbDU0GtUfUAD7iqgb1tuI7n+j2HIJC0D9XpKdgY+oZ1/J02FHP5MAccTlyZu5HLUOKvKwiK+G5ch3P5DCl+gWDQO0X6S9SJ3NRH8yIhCW06L/xq0x6rqAUN8sE7AZHCD9jGmNgTIKuDdoK7jrTf5U1sq9C03sZxiJuMCdcuzgSMZOhFKyziMkdmPWr1ytvy/Ot4h0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 at 08:56am, Barry Song wrote:
> On Fri, Nov 27, 2026 at 2:16 PM Baoquan He <baoquan.he@linux.dev> wrote:
...snip...
> > @@ -6010,14 +6034,14 @@ static void lru_gen_seq_show_full(struct seq_file *m, struct lruvec *lruvec,
> >
> >         seq_puts(m, "                      ");
> >         for (i = 0; i < NR_MM_STATS; i++) {
> > -               const char *s = "xxxx";
> > +               const char *s = "xxxxxxxx";
> >                 unsigned long n = 0;
> >
> >                 if (seq == max_seq && NR_HIST_GENS == 1) {
> > -                       s = "TYFA";
> > +                       s = "TYFAWEE";
> >                         n = READ_ONCE(mm_state->stats[hist][i]);
> >                 } else if (seq != max_seq && NR_HIST_GENS > 1) {
> > -                       s = "tyfa";
> > +                       s = "tyfawee";
> 
> 
> This is definitely not your fault, of course.
> 
> These magic letters have been driving me crazy for quite some
> time. I'm dying here. :-)
> 
> Now that we're touching this code, could we make the output
> a bit more human-readable?
> 
> Anyway, it's up to you. We can always address this in a
> follow-up patch. Or perhaps we don't need to expose these
> stats through debugfs at all, given that you've already
> added the tracepoint above. That would also save us some
> memory in mm_state.

Hi Barry,

I am organizing this patch series to prepare for v7 sending. Thanks for
the draft patch for the human-readable mm walk stats. I'd like to include
it as the first patch of the v7 series. Would you be okay with being the
author, and could you provide your Signed-off-by?

    From: Barry Song <baohua@kernel.org>

    Signed-off-by: Barry Song <baohua@kernel.org>
    Co-developed-by: Baoquan He <hebaoquan@kylinos.cn>
    Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>

Thanks
Baoquan

> 
> @@ -6121,6 +6122,13 @@ static void *lru_gen_seq_next(struct seq_file
> *m, void *v, loff_t *pos)
>         return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
>  }
> 
> +static const char * const mm_stat_names[NR_MM_STATS] = {
> +       [MM_LEAF_TOTAL]         = "leaf_total",
> +       [MM_LEAF_YOUNG]         = "leaf_young",
> +       [MM_NONLEAF_FOUND]      = "nonleaf_found",
> +       [MM_NONLEAF_ADDED]      = "nonleaf_added",
> +};
> +
>  static void lru_gen_seq_show_full(struct seq_file *m, struct lruvec *lruvec,
>                                   unsigned long max_seq, unsigned long *min_seq,
>                                   unsigned long seq)
> @@ -6158,20 +6166,16 @@ static void lru_gen_seq_show_full(struct
> seq_file *m, struct lruvec *lruvec,
>                 return;
> 
>         seq_puts(m, "                      ");
> -       for (i = 0; i < NR_MM_STATS; i++) {
> -               const char *s = "xxxx";
> -               unsigned long n = 0;
> -
> -               if (seq == max_seq && NR_HIST_GENS == 1) {
> -                       s = "TYFA";
> -                       n = READ_ONCE(mm_state->stats[hist][i]);
> -               } else if (seq != max_seq && NR_HIST_GENS > 1) {
> -                       s = "tyfa";
> -                       n = READ_ONCE(mm_state->stats[hist][i]);
> -               }
> +       if (seq == max_seq && NR_HIST_GENS == 1)
> +               seq_puts(m, "    mm_walk (current):\n");
> +       else if (seq != max_seq && NR_HIST_GENS > 1)
> +               seq_puts(m, "    mm_walk (historical):\n");
> +       else
> +               return;
> 
> -               seq_printf(m, " %10lu%c", n, s[i]);
> -       }
> +       for (i = 0; i < NR_MM_STATS; i++)
> +               seq_printf(m, "      %-20s %lu\n", mm_stat_names[i],
> +                               READ_ONCE(mm_state->stats[hist][i]));
>         seq_putc(m, '\n');
> 
>  }
> 
> >                         n = READ_ONCE(mm_state->stats[hist][i]);
> >                 }
> >
> 
> Thanks,
> Barry

