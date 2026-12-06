Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 507DB606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0CSIVoV
Received: by kanga.kvack.org (Postfix)
	id 672406B05B5; Sun,  6 Dec 2026 01:34:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6228C6B05B6; Sun,  6 Dec 2026 01:34:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5113A6B05B7; Sun,  6 Dec 2026 01:34:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2F1C06B05B5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:34:18 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BB50BA078E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:34:17 +0000 (UTC)
X-FDA: 85512593754.21.0EE938A
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	by imf12.hostedemail.com (Postfix) with ESMTP id D30214000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:34:15 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=d0CSIVoV;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796538855;
	b=5SJIqQbI4KNRZqXx2iR7w5/K+EaaGs9jBAo8sKXaiMTBSj95+xE+m7rZvAXphaVg5bNccS
	ZUiU25esmc4O0PJ5u8o+wHTqUSoCTEQjCQ1NhWbaySMIg88ax+aj/x6KUH5g7OmBBaq6JG
	+aBYQgGZEsw9mxvecqf1AKd1Z8B43KU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796538855;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
	b=aQUE5yKn0owIXRZBW4GmBB+/Vy5ZDyOlKPWITDAGznUbqpXdfH3HVCryHpo0qaVChKKSx1
	1BCrPoFHWJ//ZtrwHhXh5IM39oKriS8VIKEvMNT5PrKcH596+TOAX8nRd7p9QyrqWWOM+S
	7FrsV06qQ/M4HGtUskJIYbtGIqlxRqA=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=d0CSIVoV;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a50e0f92so540695a34.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:34:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796538855; cv=none;
        d=google.com; s=arc-20260327;
        b=aj5CtK57al5BLrUhIIqFCVXRL+pVQixpZmXFwf4pwi2ib5ZgZK4TvVogO4Lo0LyWvV
         4eaXtHcFKhpWXuAac7jCEJRO+LE9osv5rlXbccmQr7WwezoHe2Ll4yeyEiRN+MUPQ/dV
         W8GMpiqIh4WtVWKGa4lRldGyrTh6bmmHkseYG4gUYlN9zyZc6rAwm00TD6/gHlf8MUeX
         KsoefUv4Tyzj+0ldYQb60/ZPLIch+YCLqM5WttGmQQEhR4urg+/LIW5c0ii42ZsgCufX
         szsTuCuP/jLXwzSW4rs61lvlpV2ypEw8h30TUa4rCsqRE9JW2AR/iuAV9kziMVXunPwg
         fl6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
        fh=Lt9cuRfQi1PBsVVHarxEQyx5zAiHDQ0GL1yiujscnbE=;
        b=Vx/R62YtyXOAE1nULeWUjpM/z1ytTnDPuzPhL2gE9b/b8HU4K+ESkSS3x1jkTgaSs6
         3bBPxIt81o417gIGAUHvHll09i1zqQpdWBTC0G7TdU2kP5gWvLqA8JDEqIQaDIiwSnPg
         FR9dxYnIAK+vEnSJC4wP29HV/Yj0IIKUYh9ZhuIwPGG/aj/thsUqhmbnznqpIJWRl0KD
         by5nEIYhNAk4XjU1zH1duoC9BlIkLkzSEjIskfI7d6wYZ+AdSSQIUKu8AmFQhosOsKQZ
         zb/mvlkqsb3Yog6rVBoDcJy8IwiAgODWS1GsDSx8Q3ijuuFMK1xJl1F2qZqJdmUeZkCz
         LwxQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538855; x=1797143655; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
        b=d0CSIVoVqEaoIVyiiL4AJ9Wf6W4h0TA+ISSy+aX6a5f7Y62JtvzEm3r7kEllXcUhJ7
         I9RtuzKwhAjnfn1wjjCE1NbXk1xmYzgJlstkqFtczKISVf4Vjfs8oF6+/S1MgbIMHT6p
         68ohbEBmhSeBMkSRVnCuJtiQyHPXPcIww8ebBK/V6gKOcf3LMTpnMTvxYrbcF1X2xODK
         aqSXjcUqONCDtDApS/3AcTLp2o68BAmcv4/nnK3P2QPoiZUjOCFPlzCfXWiP6bCWiO+I
         0SGzlF9n8i+PnDutqz8kO+2ufwq2IO5xt/oPL+RSCzGry1YTL9MWx7620QYU6w4MWwX+
         KsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538855; x=1797143655;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyMb7n8L1MjJuzJPSThVhuV7SiY3muMLN1oNWUIQMNg=;
        b=h/+xMASbdWHAv1sO+Ye/M3qqgal+QWZWXIxPa83aLWcO89eSCaktd5N8wZ6N4tlLjG
         oUEffjfsvNsFEvd0xW5lbyFmUe2UnAsizEywzNUM3eLzc0i9mi5yGSEdbj/kkKeIgWHh
         pAn7K/SjcTC3XYnvoCeEuPND2fAtDQRaAnXeINEKKjdqFYHiQ8GASJS1grA1OsZr9Ijw
         X2YMF5GUleevchMQw5Fwe+poifQXRqugcBwgoUQdt2EUq6XK5BUAe+JA7hMTYk8WlAtk
         WtgVsc3FaJwIfH5J0OxJQbJHkdSzxU4xje1DzPAuG0utyYBph0evY2FAUqs6wgS1kgiC
         eNVg==
X-Forwarded-Encrypted: i=1; AL+hErEcyvjxvq+X51FfSndaAc4L1T0q18UZjjTn9AJftFcMHNbSxdE6NOQxgpc+bf85J3a9yQ/2lzlNaA==@kvack.org
X-Gm-Message-State: APuU4Z/AQJJkV/1lUdMkurMzbwoqpnjEGXchKdHcffrc1o01GTpEw2gF
	AhTpSiYWwQGlrP0TBYa9AMhHhMzUtQ/WCILa9JmnhPtzT0T9TlrbW3iKI9fofWFCtd/pCsU8l9q
	UyGvSfCaUzK3y1wm5IPqWLTk+aKYscZQ=
X-Gm-Gg: AZFdTZdl6GeIFWc60NHBUAdizckhC4jvQJIeXECaqahzBvOg+y7DlNd7pY5t3cMVGxR
	P9AfOqov51cWaJWeXXsDPsFOrcChyDYb53DBMg+x1EFhuZdZZOfPFpdmkPQ6N+RXqoF/uBK3+UZ
	GuV1kJAOLMjrwPwb8gQj0r+VK+4pjN/22gHtPjko2TXxmUmAp16ZXBZivBQa9LBpWqMe1zvENkv
	692Jta+s76f2U3KRl0VQ+HXcL8/rY7BVmrlJu99p+LBqaTz6NM4270GweMc7gJniZeERkj5rEgB
	p595qG/bLvHq1XSMIuF6UdGDLZYgn2HHAtc6fNz3PSBJnDVpVgqkDQWfPRW7KWacJNoYDWTkRot
	r/yiqCeBqst4h/C8RJk7JPcM20ZNgv7+EBFwyPgivofVr9P4n7rsbsVsnSruqTuz9lmakEYlfUy
	B+iqhDu0YNyAHjGgezLMPejt+SckY=
X-Received: by 2002:a05:6808:151f:b0:571:ceaa:3e29 with SMTP id
 5614622812f47-57f201a6b0cmr5288506b6e.0.1796538854764; Sat, 05 Dec 2026
 22:34:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 22:34:13 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261206061915.294783-1-lienze@kylinos.cn>
References: <20261206061915.294783-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 22:34:13 -0800
X-Gm-Features: Aa3M54oiBs0xgV0sSZQSxxLL3v8MBTZQ5g14KLyZUuxbv3HVxvtHSwm3DKwiyAs
Message-ID: <CANOyQmHmPoNOqavHTMvf9PRYLvs0ByGwuCiyY5he+MmDAZ9xAg@mail.gmail.com>
Subject: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
To: lienze@kylinos.cn
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D30214000C
X-Rspam-User:
X-Stat-Signature: be9fh8r8msknwg75coqeir3rseor53j4
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796538855-665775
X-HE-Meta: U2FsdGVkX18gf+B1ciZ7vYix9R+GM4uQLkQ8ZnI+IiuAUIIrsRVCB2N2xuz5MGuLpWSpFR0JgK+Ve8vSK1pCatRE4pNRE8inLOaeKMNxis9GISElFewuB9So2pyD/kI9qv3C1h6czUuPVRlndmw4pmcAz8MMVDE0tyci4+ZbdHdfkV3oj5ZdKRVb82wonEPFwTxQ9IUmK5hXaA4LBCg8JUlVYqAOJJ8qemLSDm1uVQ13zsgkZnM2ws9cytKwvs3Pw2l6GW7beT5sNtoqKBjTCwwehtjArCIBMGTupGrIgHOiZyFM3fOV2JQWvdh+74pbQmNdgieFU3bBCdB99qW8qBL7v003Q/c1SgojbyTEwF8FhfAD0uoGEm5he9SSZD8ZysI/aUEVcBSqs0LslpeNg+fZrNPGCNkNUjaOQwpJ1OaCJwfxMB3tiWG3T3darCNB+QD6hWZHo1QAZEq8b6YUtMoKp4Uev38wCJybGxC2iyt9+Ab0hIaHVQiP+j83BAvprZiq6xpKgrdsYrfZPSfvj5Jxr2kPcWBCkzKqO4vfFlgxgJ3MZ8AGMkEtHC22sDDvki/hr5CwQIb1fRdwSAJNp6E8GxI8PLeUFQqFW5hzkcDIfnrcbxmI528Fz0yPXxdm/IzMoDeyuP44cNoV1+uTLTsNniAPVhAkdSKc8AMJf5eYIPOYJ22mJ54zoRx3H8yhd6bJxE9lIQwmu8hyiRlfDngTRk5SaSLjzpIZk4nj1+Bb0bBtfComf8nbVp4/XNbu6gkEGghIa3trBVQ/DkR3CZ8b3Bxt3Zb0kOYGexQVZ9oTPNBUjRh8zOQI/yyjKn66Cay3A4GC97KETJZC+ti+p4ehCPb/FiVd6serDdMvA1ZFRjRSuiOmfejagxRFV48Jw1419cMyjSZ8ZYjdvvPegD4WHVjySkTgo/090Md1W2Bv/0u0hj7nXlF1bScTYmFTdcwk76nm1CX0EYXy8y5
 io93weW+
 L3CSTo9SC8fh1VDLlarDD3oAOFMDQEYBdKkDS5V9mXZa+oC2jt0QElGwG6AiUyDs9lNE4hrW7MLF0BWKwmCBfUqEI5oAPgo6OUlx7mpqw2VBsJBLasI/xOJqD8R+SX4WXX46cF3QD7fipNekck+9pePXQ6vc0iXGwptAfQdMKxKkS6H0VHHzrfaSAgYAq9MUEbG4PrbRsadlLLWuTItfJCZTW/Ae6LVd8gGDIJlKZBaAM3JvKljD4Dmc9jauL9nfzxbRhppXMkd1RoIckhVzXxlfWLVruQeA0O8h2Tqj1ZsFaFYZdGxdmUEIekvmQlQi2wGSGQDgG0/GD1PFDNRin7sEAC+RzttnHGpOCrjCkmdrdx6BfLwU7Kgs3u21JISFI1i/5VoSGpEBQz8tXilsVZkhI3viWFR3T9ESK8vY6KYSoKs9TugbnrS0xJ2gT9t5E800zm0UIPmt4FnzWvgMStZflKP1/glInXd9H5Ga9/MnSPc6VY2uaRhuliCUskpN8J1vEzE9eDzUhkWj9Nth8siZeK9D1cHXiEWdYqtK0WZ+fS8T1pmP1O9TtrDHplEkWHZ6bjfHuf0BvX8XJi2oVqSuatgHU8qCUyZ3pKPXCa+zpsi6xhc6N7pNhHYMajXooSyY6Fm6ieMBXqj8kjEfkNBHjNH9fJLreR6GuBsjcJsZZSLSs19jflXHHmQM9lgaq+mUJcRfm4x2YYbQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

IMHO, the code itself looks good, but I'm also wondering whether
this issue is worth fixing. SJ, what do you think?

For the code itself:

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Sun,  6 Dec 2026 14:19:15 +0800, Enze Li <lienze@kylinos.cn> wrote:
> damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
> reference without putting the old one, so calling it twice on the
> same target leaks a struct pid. On failure it also clears t->pid
> while the old reference leaks.
>
> No in-tree caller hits this today, since everyone calls it once on a
> freshly created target. But as a general API it shouldn't rely on
> that. Fix it by putting the old pid back before installing the new
> one, and leaving t->pid untouched when find_get_pid() fails.
>
> Fixes: ee5a5b0a2813 ("mm/damon/core: introduce damon_set_target_pid()")
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
> mm/damon/core.c | 10 ++++++++--
> 1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 6dfa31cd2207..c04c9656193e 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -872,9 +872,15 @@ void damon_add_target(struct damon_ctx *ctx, struct damon_target *t)
> */
> int damon_set_target_pid(struct damon_target *t, int pid)
> {
> - t->pid = find_get_pid(pid);
> - if (!t->pid)
> + struct pid *npid = find_get_pid(pid);
> +
> + if (!npid)
> return -EINVAL;
> +
> + if (t->pid)
> + put_pid(t->pid);
> + t->pid = npid;
> +
> return 0;
> }
>
> base-commit: 43e4338eed2ded03cb7ef3f0652eb703ca32af44
> --
> 2.53.0

