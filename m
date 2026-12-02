Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B40BD606A338
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmwpVKcF
Received: by kanga.kvack.org (Postfix)
	id 4148E6B0629; Wed,  2 Dec 2026 01:41:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ED2E6B062B; Wed,  2 Dec 2026 01:41:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3297B6B062C; Wed,  2 Dec 2026 01:41:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0046B6B0629
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:41:55 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 734EA1C1ADA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:41:55 +0000 (UTC)
X-FDA: 85498097790.30.6669786
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id A55B740007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:41:53 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VmwpVKcF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796193713;
	b=qUW/At8mdElFdzgRZUjumUL1/v8nPzSVbYd/v4cS4ew6G/nD+4j2rKenKYSmhL1edWYV3V
	S4jlRjjuKHD9pQf8ousTvw1rqzVHWaylKXXO7gLSozBA59YPpUbc778/DocDX+8JAdbRqX
	DdiO4Lk0R0l8Xjc+UFS9H8dzxp0LFl0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796193713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=61wIluHVa7oO2ZapfDFU3nwbs+jiDyuJF/DwhWTAa7Q=;
	b=a6JCc6eAEzSY61cXgYWECUD55tujZXhnq1qB/dy1XyySSb/LZxCjXeL5QpPkeuUFoXcrhS
	EDhJkFHYIwinyrxHiEt4T4kW3vZt4u3/JKyvwiQbj1jsELTOolZaepwD/C5PGwru3K/BiP
	iIXbxgMqpP8bbSSyWfeNKLMDmG0q+SE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VmwpVKcF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 646D14177C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:41:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474121F00893
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796193712;
	bh=61wIluHVa7oO2ZapfDFU3nwbs+jiDyuJF/DwhWTAa7Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VmwpVKcFsnHiqNixk/cc7g5nKvI3zMAAPHRurfy5thZMpxiNIyhe2yVGdhvs6aVCh
	 twL1Fje7+9ZDY3A9Q0cP3VTqNkMBMf77/8Wd8QycdRx14VT4ZuQxh+dHxlJfsOZHtZ
	 vOWY1fmuvJLxvUPi30ACaTGhXdI+v6SBPeyEiR6m4hd8sLIEURvcvuZtG/CdjgO3Nb
	 mHq3/OM/WTpi8rdeI2cMzRNC/+a1SyLPiBSg0ElQ+PE9K42w0dn1d4l5IufscVKqHQ
	 rU9679H8YSx+NtzCTGFLHDkzfHS8+OH+/n6rbO4cmbdiap/kPOezNeJ2O/D3LZ7bxj
	 ZKUOjx2xJa0ew==
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9210f2622ccso135390746d6.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:41:52 -0800 (PST)
X-Gm-Message-State: APuU4Z+VRhYCYyduwelcxZv9qA8CdAbKQZIInpUfcCDGAZNNtUywGn1R
	/pCavozn+7HjcHTY7b0kicmsil5jyxQHGx29d3g1tE79nmSLNsppqedr+oVU2vI/JQx1CifoYI2
	5Tqc7ioUeJYJrPhlL9Ram33nVyTsuLyY=
X-Received: by 2002:a05:620a:2548:b0:93e:c12c:fbb7 with SMTP id
 af79cd13be357-949bab3ca86mr7370459385a.68.1796193711740; Tue, 01 Dec 2026
 22:41:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202061720.284064-1-baoquan.he@linux.dev> <20261202061720.284064-2-baoquan.he@linux.dev>
In-Reply-To: <20261202061720.284064-2-baoquan.he@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 14:41:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
X-Gm-Features: Aa3M54rptzNYjT1bJR_SYRqyRJYQjDIR97PePQFAhlQzafhkT6_ccldfcFr67YM
Message-ID: <CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/mglru: use a common helper to check evictable type
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, baolin.wang@linux.alibaba.com, 
	hannes@cmpxchg.org, mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: A55B740007
X-Stat-Signature: d38rwainakfjsgc7pszscirke3eado46
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796193713-734950
X-HE-Meta: U2FsdGVkX18Smdbz1cElYs+ZUukzUF90fz9tOLatk3GgN9KXWNjtqAMGTmw+ZpCOmv7CD929ZbTO3TYS2NMQWEwYoErOilQCmCiDETz+4Bvk7sJIzEPEp9XHl+qES7DTTM4uElZANFVb+tbm+sOfSxl2r/vCsYYrRF1Zd/3R2q9XQ5po0ltH1/nWbHUeQMGH+pKsI5GZQfzcmWQCMOs0k+JoLnfTo/Mcm/PzZC9h30521ZGfGu0ReKo1Gp0gEQXZcUnk9aMXpqYHRdzon4i9C6oThMSMcZUMKAwnFHh1rMrp0GTnqc0oDrMlFHVyoGjiftr/MpiWTdP/+6MDiLStQqkio6RqVssbNay/BBMzHpwevaaB0mI1tcYqiykhjOOn57vqEaf7tWVc7auy/q9ETAqfv8SlQjrPuH5WWUicxsEJs2F9/aOCMad2qtliOb/9pDQw33BtnTz75ZlUra7L4HXLrz+N8jhfVsgLxBtn3L5ZRVFsHixZHS1MP89R49rJRaes/kjDvZnizwgGdQ2dqijqZAPDY17i4DAIg9Jszia/O010b4VzU9d/ozqAJX+E9gX9xojWne0WVdyiQG6PaNAByCyb7qwOqFwBTNL8xP2Os4t5lL6gmotGUxs1UTzy+qBGOeOoc8UMFNEOqVHA2R+xwlHFoo3634Nt9aHmLMOrfuUVfayeotJuPlCD1J6sRLIg0f+HzLHL9fChq2/1um02lGrnKcu7F09E2RWZOVEj7+LFqvi8Pu27VS4Vozt8OB1l6K5At08yBQKkKZp3l2MUw5BDUlSRfYBJZkhD6dDoJcvS8Sv7STv8H0F31j3OS8lwa0OUFmme6QR5X253VavsoIhWUElHWl27QJlkqP9z3x1BOKOk+CVWChK34L83UmATf9q8KF2L9y2j6hzhN6bm2WYHb9G3qBaiUMK7V+fIVrZMh8U8ZHDsOvBsmr+BXCAEUJColICd/VuvGw5
 w5gy1Vu6
 3uqOXCxnlwgsU1NLx8l2gI1/ntBKHz61lnmDWuJUCRUZgq9Mp23kWj7PO9h8IBzvV7Ic7rW0wVthnhqDvscQegM/6EqcKGeZRjvrxY1aPmzUswIlD9WY9QTuznjYHcrUjLldKTnRiwwrToav7ZS7hPf/UN8m2fmfXf5wn+f/vWxCJWsSqtypusAL3zJFHwASJOLdAjaBtf/yrmyQznv8KvQmzZcthoki5mGiVxmJP965kt40KDTQ28QcefXh/f0HpbUnWMtZYMXzZF6xuL9UikpjxIT4KGPAwvgdFLDKXr/muXQYL/wAGAaNhpoF+nOUkLDGy0cJxyWtY5CrKlch5pNarGmsS+LGPcb4Gw7qlrD/YYKgQJnANqxq3fQcnCHe1QoWz2KWQqITvi7ZpPezDmR8WMDQynr31pmy1Y2fbbuFP/gp51/iVvDBTNk/k3lW5sOPAgeAkpF+Z/9W28MkyQM15Kik5t23mO3S9qr0k8cl0KQ6+Baj50fvgztOvs371WYvQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 2:17=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> wr=
ote:
>
> From: Baoquan He <hebaoquan@kylinos.cn>
>
> inc_min_seq() open-codes the evictable type check that
> for_each_evictable_type() already expresses through min_type() and
> max_type(). Use a shared is_type_evictable() helper so the two cannot
> drift apart, and rename the done label to advance to make it clear that
> a skipped rotation still advances min_seq.
>
> No functional change.
>
> Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
> ---
>  mm/vmscan.c | 17 +++++++++--------
>  1 file changed, 9 insertions(+), 8 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index be89bc2528a9..257305fe1cce 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -2785,6 +2785,11 @@ static bool should_clear_pmd_young(void)
>  #define min_type(swappiness) (!(swappiness))
>  #define max_type(swappiness) ((swappiness) < SWAPPINESS_ANON_ONLY)
>
> +static inline bool is_type_evictable(int type, int swappiness)
> +{
> +       return type >=3D min_type(swappiness) && type <=3D max_type(swapp=
iness);
> +}
> +

To be honest, I find this quite hard to follow. Can't we just say
something more explicit, like this?

is_type_unevictable:

((type =3D=3D LRU_GEN_FILE) && (swappiness =3D=3D SWAPPINESS_ANON_ONLY))
||
((type =3D=3D LRU_GEN_ANON) && !swappiness)


Thanks,
Barry

