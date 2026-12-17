Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E146606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=meRzIbMS
Received: by kanga.kvack.org (Postfix)
	id D8BD46B05B4; Wed, 16 Dec 2026 23:52:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3D4A6B05B5; Wed, 16 Dec 2026 23:52:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2BF86B05D3; Wed, 16 Dec 2026 23:52:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A4DFA6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:52:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 44E8E1A01D6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:52:01 +0000 (UTC)
X-FDA: 85552252842.16.702EB6E
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf19.hostedemail.com (Postfix) with ESMTP id 58BC11A000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:51:59 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=meRzIbMS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf19.hostedemail.com: domain of stevensd@google.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=stevensd@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797483119;
	b=Vk0qsXN/TCSL0ba4fYRkLcc023IKWq+zLbCmbB8P+EvtFWtyWO5QrhiwXaDVwqKB0+hAvj
	BkXeTN9KJuRKRqHHMSdidv6G+q7M/AB/kwvzDcyxvuba3cyzUqYKiDiYWTR9pDcT+kL/Cr
	VT+EBKDdwq0a0NBtOwAYzMLkRW8YAQk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797483119;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1/mqund0kD+wbMlrfpSIM7QCs2uuVc/K+abMu2tuoD0=;
	b=C8AscSIC5Czm8cOlcW0nlvjCTn4xXlfcVpeED1UaS9YeVqe4xqGwc092I5LDqxU1gXGPn+
	aJtwooJBEYFattKNukyv4NiJZJYLw5JreHwxwTmbGUm61Cup0JK0/D9rA60YtTW0/x0srD
	njI8EKZFOuklRt1HStZUU1+EvmiixhY=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=meRzIbMS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf19.hostedemail.com: domain of stevensd@google.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=stevensd@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a018493d57so36515e9.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483118; cv=none;
        d=google.com; s=arc-20260327;
        b=paYpJ7MfmZRBexiQR2TPKTrXVFsBt7H3eHEsiNUTqYlENcAtg4yTdvQ8k48X37TqLP
         V0HbTyhkjItF2KzJkVJvZmk/KRqcy7JIqv4ekAOWQeWcCSoWCx+G4do0w8k3fUWEy1Id
         c5lMzEsubnC/yAbVOJrWJ6UUQ70dZtLAatyYgzTLvFX/xki8YGJxCK3AfHI8SrPIXB2z
         s2+fsRJHyLn4dn+Hr86ZzG9yVqaetFy9u9LydH1bSbSemfq/0juuimnbg0eIvXZT85Gn
         RH3vcANDmXiMiaGdWZ/b6MC7onIodDmULebzm7jHnkWJGfdqrMMw2gj0107QBh9G2NXo
         EXBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1/mqund0kD+wbMlrfpSIM7QCs2uuVc/K+abMu2tuoD0=;
        fh=jsx4uW9/GtxFyOokD0jQ+uTGu0NkZg8WfxHvsj0Sl3A=;
        b=Z+DnGO6KNqOLPjTI/Ps7XzLXKpMYOd1BBMzkxUtH1CEVDGNWPHQZ0CWO/Ax+5fhzK4
         NOlCVbt+0xzVQ1yLdzfgct2odOa54xqUR6sXfYB8HFNmH1XvnixP5rO5p9s5zz9Ynowm
         VC53tRVlMa3rkhREvHH131SwKmoG8GDbVxJlF05ACVcUUY9/kdwpJrvP/GlviLnLnn72
         3UqA5y792URJMjQ925aGpgStcrwlox6IidkH9S0/G0B1rdF2GVjNCwt9/2WkZgq375DE
         gGw7+Fgo8zECgjWRbTaYrD7ufQQLSsr8ireAzazGUCdjQIovWCz6wtnx9SSolOKyxEfF
         z5wg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797483118; x=1798087918; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1/mqund0kD+wbMlrfpSIM7QCs2uuVc/K+abMu2tuoD0=;
        b=meRzIbMSkLZKFC0odxPcoFZ4NpB+iqXcMg4UaGg+Oi5xKT068nhq7KKl9fW+Yafa95
         S57mrzChjwryiZ089bYKGpkaZrSZiUAGF8V+Zheu4rA4iSFiTG/NKUtveViqzzlyTXco
         a1YMfQFoEqzCbQgs+CLL01S4xgLS4afweoTFgbJ+5lBDtWLRDohzZzjAaueGJ+r61Ppa
         LdBTC74/Vc05RF4f6gWaMfdeS/hgYnuOvzPxEPgnheCLjwxHTjZLcUzO0fccRODHgdJm
         NI6nW0P2iAUidPfr1B9+BxtRrQixi2DQgRlorOLOp6FDgyAxCEgdrIG0jkT2K0GFBJXN
         pIlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483118; x=1798087918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/mqund0kD+wbMlrfpSIM7QCs2uuVc/K+abMu2tuoD0=;
        b=UDio5ShzhdiAZMtSOnaVLKVSwOnyFtZILN9bSe2us92OtbQC/4nQUgw4uKr3YWQMTE
         XIvPRNlqwqhfLIqPBfTxwv2SMwAKU6dfkok6D29+PiwyRGuzWXWWLI+yERMrhOotoAYB
         pjMUqgbXKC/5oHiGvXyq504Nm6iuB2QJCCHZw98yGy/3K8zuTtPbgXpx1HJox4OHToH7
         egX5qb4++hT5EXO3Fq/1C4D7kYd/6RXnpOx/fPBHB2IN2gNHrZPZka0MMxZiKbqB1/S6
         0h+rAc7IfyBC2V3QSpOWNQkoCy6qNbp4DRq7Wfp0jJWlrGliIOwlfHJJORwUZ4HdZH6O
         F1tw==
X-Forwarded-Encrypted: i=1; AL+hErFoiynsIEXYz3S6Ku/a3acmHJXCTAKDx5I+z5O0gdTTa8O+dp9ts10NjTwuJLPvy+zY58AGUzGESw==@kvack.org
X-Gm-Message-State: AB4q+uHk4B92U02vlJXp1rQcCL2CfsRBqQ1QJKCWKU6WzEMeUvMdTTrC
	Op9WZ0IY4J5sGIEuf6/vxgLOTpIt8swX2O3DErE3CrRDRc66UHXAVD2MLDfU75iVK3LcsrW3b6W
	NbA0aEtVwFI27DyP/TlRx3yDOEJ0HbhhvD0B3TZ6Q
X-Gm-Gg: AZFdTZez2AhOfYT+WkiRbmK5BWo//u4Q1MRMsi1eTgf4Djy/FTRfBDD8cZ4VygzKnUB
	/gB/SFA9l8bBYu3YsfW23Z8Z0QTgD8L2ibfiWPyT5ZqKdEOQnmjfBvY3HtiA7OVW2wm0FuDywvi
	5QWLpJrnBVcEy2UUAd30t6Lih/+KfQc/VI2PF9Z8QxWSKWSanNqOruw9GA3dFpN+X1AkJNgwbLF
	QrgHPTgVoOL0vWTLzeoHSmfezgJH+tB31Scd80iBpI2HvMNqOs5JOxw12WX3iRN6JekGWiooNlJ
	ctSBqoG45rHdPFVJg2/NlaUSQ4UHmfrRgcYITj5TuPd/TML2juoTff5BuBwTI72nUel4RFHNy5+
	imATMYufazne3VREc6GnRMRnyi5LRzn8f+PdxY7Ecjs7o0PtfPviDR+YnQFjqFUJO/F2DuTrZhg
	WWp9W5/MvKBE9URyftYTiTXz9gKYqY/zIssZaJH1WmRovtZ2wtS4n8obdRwnWpcubA/pF0+Ar3
X-Received: by 2002:a05:600c:34cd:b0:4a2:1912:6687 with SMTP id
 5b1f17b1804b1-4bd9c8f453fmr150115e9.2.1797483117320; Wed, 16 Dec 2026
 20:51:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com> <20261210115452.2307048-1-ridong.chen@linux.dev>
In-Reply-To: <20261210115452.2307048-1-ridong.chen@linux.dev>
From: David Stevens <stevensd@google.com>
Date: Wed, 16 Dec 2026 20:51:45 -0800
X-Gm-Features: Aa3M54qsxVcHCZ9fFn-4d2Vve0ZGd_9QxE2-bSebcm0FeidcuoNmv3UyQHGsjKo
Message-ID: <CAOiLmNE5wADu1KcUJKSdz0zy4_Mppo7JD-1gx0Zjs-=4_q6F0A@mail.gmail.com>
Subject: Re: [PATCH 0/3] mm/mglru: fix cases where the memcg LRU stalls
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	"T.J. Mercier" <tjmercier@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 58BC11A000B
X-Rspam-User:
X-Stat-Signature: mf1ahi4h4a6jtq8nr18jczjikunex7s3
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797483119-28984
X-HE-Meta: U2FsdGVkX18Hj3TX+cA0U8kneZElGkod07U8SZ9rzgwxONzhzQkNW/377KMIhW0HD8/WjOGcxY4GJqsWdM2sdKyFI75+HyTYzp1dLCvtYD/im/JaoeuW7PI8saVM2gHJY2/ITlQLNsPEVERkFmfH16AYkvJqR1wKCWklQjBiJjmzh8qzHyxATn5a6jscgD5srmSwA3/Ljl3LOYyZs+xN6/tOQZ6g8NSx28xykaS7C6E7BvTAWtqsEvigpkrC3Mtg+tG0Y9iqoseWiQt5CtcIANeTvC7jNTH0EA/tIbpEzTGb8wl1JFw5TVopzIB5rv5paGi0IoH5hzHEjGlm7shqOlGT30FkEi39UC7kIV7kqfSPpFZMbuygxZa9PULDk0Js+9zWz+oc7gKnWCLTUrHGcmQISt05bwOtkX2LFbU7IFfZRFoKnYsrwzW1EzEdrnFR+cH65gJCoMtdjavUp9dRCpKuGZlodeTAiQcwRjZhP5wcTiC3V4KNXcRYxXQfyv8U4pUcSl55dUvfgdQZsuczmDFYLOOlNgahofwGJT+DuF6kQzDz4Ds3fxpXPG8c7sjrUTX5GBtGPFou7Rn1UZFS/ospBrZ6KluFzY2I14yMIGb0/gFwbvDwWeVIczulji9k+XjdrS+HeO4QnBREqfFLIcgtted9Aiep33GI61K3wXyv2Nm1EhM6zrwSnhCI5iFf+FwkmPyTBHIL+p8Tjb6ElrfctcQ9d25LMWc/2YvhymaxxWZ8rFSSlZpXJExmCmUWzMYvAr8laMHBwYBXRodJQAUONwfEAmhvAWg03jQJ8Z9Ae3NjyX4z4X7E4Z//Bbqa6YbEdaheFyYjGQzlDysYFlvGo+bQgMwdVCwleFIcEgXRvpuCgGJBzrJ1jrGLM5Wo7aMW+5vwyaMzneQ9kKV3P8tD5WgV6Am4Ey3IsY/M8YxddBPmscRshwtkzhUpvpVGI5OWDtTjDA1mqiOJxXo
 YwI/D21B
 enjWErDmhnuegSDjzvg4L8xoQRWLsZA3vju/1gsW7BsY/PgsVsUbpV0kL4AeD2UysHI2awkKqMKACBJLXAcDTjZoHYlSG1+JV/cI5j3Eyl6+9d/IXQrF04g5OibU0S2mzUQAoJrSnEudIRJ6HQH4SN7RAr7TzcltShiMzEhkmewg7BSdv0yhtGXDamneAa+zy53PMBKSm3vaZCXm9l7YB/AlvaCay5FaWnLqoFpGWfnnKlroZ3S+7dIgvtBfOr8XtgD7YTML5hjPreWaNxQq1GatSC7JP04OlLt9vL7cR5yc6NPwwRD8O6FWQGJ4m57e1RfUMZC3RKgArq45kCQ9TVB9VBIhrDRnCmMeBuVCy0oBNndhMA4bmOUGQQlvxfo2GtgBQwvJlBx6W2uINxV9M3XK5WNuNVzYpzQbQEoBg8xes/Cltx7p1wofdvAmhUj7xdRY7Nd7c548hxaJWWVN+ipATbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 3:55=E2=80=AFAM Ridong Chen <ridong.chen@linux.dev>=
 wrote:
>
> On Tue, Dec 08, 2026 at 08:47:09PM -0800, David Stevens wrote:
> > Since MGLRU only scans memcgs in the old generation of the memcg LRU,
> > reclaim can stall if the memcgs left in the old generation cannot be
> > adequately scanned.
>
> Hi David,
>
> Thanks for the series, this is a nice improvement. I gave it a try on
> an x86 box (mm-new fb7215802075, 8 P-cores + 8 E-cores, 31G, zram
> swap).
>
> The test creates 64 memcgs of 128MiB each, all hot, and runs 14
> threads that keep writing 128K to the root memory.reclaim, so every
> call goes through shrink_many(). Each run lasts 5 minutes, and the
> numbers below are summed over 3 runs. I count the calls that
> took >=3D5ms/10ms/20ms; avg is the mean of the 3 runs.
>
>                    avg      >=3D5ms    >=3D10ms   >=3D20ms   activate_ano=
n  steal/scan
>   base             457.5us  47791    1207     54       12.61M         91.=
2%
>   + this series    455.4us  41427    633      53       5.83M          92.=
5%
>
> That is -13% for >=3D5ms, -48% for >=3D10ms and -54% for
> workingset_activate_anon, with throughput unchanged.
>
> This is related to an RFC I posted last month [1]. When many
> reclaimers walk the same memcg generation and only a few of its bins
> are non-empty, they pile up on the same memcgs. The RFC counts the
> reclaimers in shrink_many(). When there are more reclaimers than
> non-empty old bins, it advances memcg_lru.seq and splices the old
> generation in front of the young one, so the reclaimers spread over
> more bins.
>
> I applied it on top of your series and ran A/B (knob off/on,
> alternating) in the same boot:
>
>                    avg      >=3D5ms    >=3D10ms   >=3D20ms   activate_ano=
n  steal/scan
>   your series      456.3us  49910    750      45       7.09M          92.=
7%
>   + RFC [1]        456.1us  40183    562      55       4.79M          93.=
8%
>
> So it gives another -19% for >=3D5ms, -25% for >=3D10ms and -33% for
> activate_anon on top of yours. The two changes seem to address
> overlapping causes, since the extra gain is smaller than what the RFC
> gives on the base alone.
>
> The RFC has a downside though. It advances the memcg generation too
> eagerly: once the reclaimers outnumber the non-empty old bins, the
> whole old generation is spliced forward, even if its memcgs have not
> been reclaimed yet. On Android devices this made reclaim spread more
> evenly across memcgs instead of staying on the colder ones, and we saw
> refault go up. In the x86 test above all memcgs are equally hot, so it
> does not show there. I am still looking at how to make the advance
> less aggressive, e.g. only doing it under higher reclaim pressure.

I tested the linked patch by itself and on top of my patches and I'm
seeing direct reclaim latency regressions (p95/p99 from 8.4/20.8 ms to
11.8/30.3 ms, and >=3D10 ms stalls from 3.6% to 6.2%). My test has many
memcgs that are either very small or protected by memory.min, so the
first iteration in do_try_to_free_pages() at DEF_PRIORITY will
frequently reclaim nothing in shrink_one(). Previously, since
shrink_many() only read pgdat->memcg_lru.seq once on entry, it was
guaranteed to terminate when the original generation finished
draining, after which priority could drop. With try_to_inc_memcg_seq()
advancing the generation and changing the nulls marker to young,
concurrent reclaimers hit gen !=3D get_nulls_value(pos), jump back to
restart, and update gen without advancing bin, getting stuck doing
many DEF_PRIORITY passes. The patch also makes shrink_one() calls that
reclaim nothing more likely, since by design it avoids piling
concurrent reclaim onto the relatively small fraction of actually
useful memcgs. Overall, the percentage of direct reclaim calls that
visit >=3D200 memcgs at DEF_PRIORITY goes from ~2% up to ~10%. The
stale-seq guard in my series actually makes this worse (~13%), since
dropping stale rotations leaves already-visited memcgs at the head of
the newly spliced generation after try_to_inc_memcg_seq().

I think the patch might also cause issues with min_ttl protection.
Without hard boundaries between memcg LRU generations, a single
shrink_many() execution can age the same memcg multiple times before
returning to balance_pgdat(). That means that kswapd_age_node() could
trigger an OOM kill too late.

-David

