Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D83C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prX6Xt+0
Received: by kanga.kvack.org (Postfix)
	id 220036B05B7; Mon, 14 Dec 2026 14:04:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F75C6B05B8; Mon, 14 Dec 2026 14:04:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E7776B05B9; Mon, 14 Dec 2026 14:04:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D6E8B6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:04:36 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 535B3402A2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:04:36 +0000 (UTC)
X-FDA: 85543514952.11.C8523EB
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4FBF3160016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:04:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=prX6Xt+0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797275074;
	b=XIAfFvYDCB3G5I/ysUqmMtguo5ZpasG2kDSdGf8HwWQTGZVxzrognToguDzOQ1gNPavK+E
	Cf3LLg+auij/iop7yFSY6GSB0ALhUl2zwT6XMEyMr3Uyv4lKk7pS0y7LYrJRwi5Q6vQQxB
	pePxX3/rHxOouYGjZRsP3BYVivfVFCs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797275074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
	b=tCKvbaMa7H95lNJwlHfKczrsssjolT1V3eNw+5T9FhLwbxYpw2R/z+zPPstDgrF1tl8p36
	l6HuX4jjP/gzzvRFGsIc9/tVnoCbIy28NUE7KQDLjE/bDCMV6IRk8YQMk/u2zv39PlLo0J
	UKouLO9nG7grlJxo2apnkd5mSx1Urso=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=prX6Xt+0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2267414b3a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:04:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275073; cv=none;
        d=google.com; s=arc-20260327;
        b=jKORKfP16utgW31odVF0E5bpGbEYUkZgpmx1NF+ktJ9FY5YTegMUVVyXI/GMrcCBq5
         158DdfgbcawdjSqZyjTzBbgvBm44hX1zI3lTFZr7MjDk9EUrTBq2YRQghXune3ynlznB
         An6AdevrkJaJYvH5JsI39mBRj0tQOcikMP3kq9OazMFVVl5G+IqEoZLJRVEzQrRPreHh
         acQFTSjB/d+fmh1H+kQ7892LER77BrPmohIYjC4Df0DlEAQUQ6G2VKIID+GBPtF7DedB
         tHw8kaV36XXhynQldLu6pkUsSW2azAGEO7HEYIGC09as2XgMLixwnvJXVZzD8orpGTxM
         4W8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
        fh=kCiplu7uA4eDtY5+2y2zsF1nQhvRSj79f9PVI476sRI=;
        b=aZbOaDZSn+uh8nQrJIkgUqQwRAXqCzXfvZ87aQz42w3oi89We4qHnv6o2yZTO0+LI5
         bNnE9IzzSpJ2yPCMiJV7irxL/YKUbFRDJ50W9u5NVEktX9kkSB/LmqpVHEG3qj6xPpog
         E+MpDNPwHIUSSH7wNO+hSLtN/TYpDeAS1xX5DPxrlNnCCjjYZJrqb3mVAZQ9/sxx0epP
         /NVmLRaTeGb7nFjb68iFwfzxqCNn6QBoZpAmhT0pG2ySvMNauoCHC7P53bx1LwtAw+rn
         W7fbHUiCXYovu3p5GpitCCdqhUg9PNKAsHfDmXuxS1oW7OxLe2rLfr1K1QuSIgH3gROd
         nQzw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275073; x=1797879873; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
        b=prX6Xt+00fk5UGXsr0L5COG9u6gqnx7cfbs9GJpcFiwkyb9Nvc8tti0z50l/ZwO+Ff
         IDNx9iMMl8t8g8HgbMIwzSVkMo+E6mbg2kPinDDil3iJkwmflzgp+tjuRA1+HqyXWp33
         EPMdF2GLpir3NgsB/EB/TTYds8cfRME66lnM4gY8bGtqNKdexi03ZeGvOwf3jw/NUyx9
         AkXqt7qpJCg886v8bUj9N7YLLnpFa1NOIMf+v2p5Zw8inviOE6LfDrBf0EJu1vjnOvTq
         4tTQhd1LCeK/T76MFP39iU64wV1Io+foEsXhNGWIPeqPPuU4g+ytwQtT+rU16uZV55Ly
         mdCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275073; x=1797879873;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
        b=xNhrupTh/cBiy1niWlOfxaQ1Rt56nbmTSFmPXPUi0nXyKPcSkyUFWrUOP5bWeccSws
         gmMiNSsF2LxLn1BDRUGTsaBKNUp3KBSxI+BNVX9IA8HTdzT4nhlC1vM6sStQ1w6GT4rg
         jItkBrt98lgGO+me7iwfm5U0RLSsH3l+Tvmi13W9URDwEF39kuKvFb4/BTCam5nTlHn0
         kWCGM2uunJ60tkXnNb239guhJWiinMRlQ4OH6RzCGeBA0/br7IBZQq4dH41tkyTMJDc0
         mecZgq44nfO3OEoRfFQSpu7DkJo6j7BXuHcig+dYvtEIhC2IbGIxgmEVLHnqKdnqgCL6
         icIQ==
X-Forwarded-Encrypted: i=1; AL+hErEW0BPpnmr0oJVFsBsxyVjIt+ZVQqQ3bY1vJIT1vuRTj6LNoWZMFAxxWfnXr+ChM56VQpjyvHxNnA==@kvack.org
X-Gm-Message-State: AB4q+uGogrwGC3l9oCHyNdRuySykEufxlLRaovNThqv/jKF94Ha8Mau7
	ucZjTwRE0AHYgOTAQXs121dyOkmO9FQR3KEmeSRxD+rQ9YwDsA9lieCHk6QIe7Fd+l5vqvsYYe7
	r+jt09s2Iso0mVtrAMPiHmQgWMMf5x2U=
X-Gm-Gg: AZFdTZcNbxsJ1sdhWoG6eBx7uocYUWJZuDWrKt1yptpZGmRCpUcbIVCUYk626bfB4hN
	Af7N/p5tx/2KmjIjIPO5/3LOAak8VlBHDdTvkSXRTB5dhu0EQTbjvQ0OQNz2bamD5sml3ja18Vl
	3149m7rtkJ9n4i+4QUAvjitE/Ysb+kl671GZUpb71Q6/roPDhV8iwWLTew4e7Vn15qAA8Z8005Z
	uXR2v8uGqnFcdaVSt/abQIbeyBIebz3X/em5DN24q6SeDMK6I4H2r3H9Da9bnyqRUexBMGYRFXs
	S1kw5iMTiMCnymvLp665YWOL86LGn5q/iac+PRpd4excvHkpBb3cJ2gG/43UbbgCU1fP+9mlCGM
	hpKESZXhTqPy3q4/qPHJXP1XM3fVeaIi+6zyQdvq4tYHx8jHbFIZtzR2MNUphpIxzt7hZ/uDCUO
	ggN7ypWlq8GEQdtlc=
X-Received: by 2002:a05:6a00:4f91:b0:892:e080:4edb with SMTP id
 d2e1a72fcca58-8e9eaac264dmr5154988b3a.60.1797275072885; Mon, 14 Dec 2026
 11:04:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 03:03:55 +0800
X-Gm-Features: Aa3M54oL8v4kKITOVEUECDuCAKWSK8C92U2Uwv6rtw8OliucO4NKPVc7eNBEP-g
Message-ID: <CAMgjq7CDbiFoVxCmrg0ek1Gf5yh9z=-+XCZYPRLb-uAcFg0-hQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Barry Song <baohua@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: dachr4sztn7r3eh1qsja7runng388iay
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4FBF3160016
X-HE-Tag: 1797275074-4264
X-HE-Meta: U2FsdGVkX1+IDNgl807AiUnfMat4EdMOf2pE4n/VyRIXrXSfAh82ZOuA1M1JACoeEDAXY7wvnKphyoA/kAsGwdLOkDhxeGyi+rh/wuhLK4NFmL6TYI0DysAU45TMrLpZkcnTpxAifI4NKBdD6c1vyRLbrOTSrgHjIpqTPvoyRiDFWmoaSEv0fRThmzpmBNKMvtLEqX45x4WquF7XxMYOX7SkGT4zvyyucjmEOT5S6TYHTAabARIlC1k1mPYca65kQUnehzmxrq8Je8pCzvA/MS476LOLga454HQfRQ5bnQhS6xN8YTCbhEMQkc+6yfZIUV1pCuLOQGuP4oqGxQwJZcswcE1DxfH6CCQJJQvbTrI4CNwV9l4ULQGw6UBlXC9p+WFY5rv0O48dGSu67fzbpQeiqJdwkKDEH/lJQJyTCWxALJ8Qw+he9n4VTOOBKx52fsX/IAQ4kpDt/60jKa3pT4aRvg/a6wFrez+wKXg0mE6Pogj6ydNq+hTXQqGEtbF5xfxzGf+0yAQnsZTNdcKoHu97IyOuuaBpSoNSd05g21TsKKvU15C4H7UDU/6Cik6GNrD2b6oaqBk7taRuvSgFZJl+yyWqNw66FbbEldyeRh17VMqrIFo/kujxF49fNC942jiB9OnGWZkaDOkjrbrhnmixGjv++JtDr/EeeWVv6DLUcwXotfOyKTJbBbE6XzVaVEcBBFceWVsTdAHFL0Vpu/Nrrj2ZDBJ+1/RkSqh0D2wR9K+EHfxdkCS94djVJYV2wqEd4Zz7caS0joUPpYK07oV8lZhNNdkhCMvYJU9UGjnOYv/ZVhQmvQnwmzu0MfPPsayPW1+d3q6axdPFCh7mMdm0pqLKN6dcQI1w4L01Mq7VNGEVZdRza30Bq7MPnWoDBOa3OhT9oPfVXEFG0zcJkms2MEvhN5q3tN2v9SManNjnE481LR7DH2KMbLHOwHzSOZbaYIa27+XKJRZmGJX
 PirNDqkP
 IaZtJEIiQpTTWu/WDry/yBVi1WhZyW2OCGZ3G3qBIeMq/UQoEId2wN/Qs4021lltUkHYZhVtFXh/3XWUDUXCr9FgbFDkZ5lVUMuIvjQKwbVtitDVCw79swG6TbZsMMvmoEjPMwdtOVntGzsahMP7rwuZ+9fQBTGvSJhfP93UbjqwjbzX8cGzyKxkD8kthZe44OK4ITZmQx32Rb/lXdI6jOrH9FjBEP9OJ9mcSHUPYscIlF8pHA5Hp1HFyrlEfXkomjh/Q0lpwW9fYWSySu5lTaOqF51bO/E5rMArNWHVzaB+edfgaubc9JfmQ732GkJUAQiqTXMo+pnKmCUlSqt04UbsPPubupB5QB6KsI3rEIMrj1QC2MNKkXtCssoENAg18j71a06UyPb70ETI5Ngx95jcZ4YD9VYkY34AG4cx1AeKnwJDpel793frCOriQsH4tju0mltOG387cwEzbg6KYXlckdrkHCNWbFZA5xskIucxnzlSsMPB23ezoentCMuZyQD1CORuxK6+jBFjceMOM73ZjAHNeVoRB78ti6P1uBkycYLj5UqUsINKYb9edSul+yVoiZfrhs6NPxalv6EKk/uK3Z1ifn9jhoqMfdfiVNw0suMSEVQLwgowt4LxUHMyK+PYlsWYqm8B3MyXKLU6WH2ry8kT1Z9ya31mMcl4GwrMs9Lo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:36=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev>=
 wrote:
>
> From: Ridong Chen <chenridong@xiaomi.com>
>
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
>
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
>
>                               workingset_refault_file
>                            classic   MGLRU   MGLRU, patched
>   A kept                    +48648      +0          +48643
>   A removed                 +48648      +0          +48643
>   read back in A            +48648  +48643          +48643
>
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
>
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
>
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  mm/workingset.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/workingset.c b/mm/workingset.c
> index 1504f91cdca5..475b390977f2 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c
> @@ -302,12 +302,12 @@ static void lru_gen_refault(struct folio *folio, vo=
id *shadow)
>
>         rcu_read_lock();
>
> +       mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + t=
ype, delta);
> +
>         recent =3D lru_gen_test_recent(shadow, &lruvec, &token, &workings=
et, type);
>         if (lruvec !=3D folio_lruvec(folio))
>                 goto unlock;
>
> -       mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
> -
>         if (!recent)
>                 goto unlock;
>
> --
> 2.34.1

Looks good, thanks!

Acked-by: Kairui Song <kasong@tencent.com>

