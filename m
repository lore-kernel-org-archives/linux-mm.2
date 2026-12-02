Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7194606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AR0pogh8
Received: by kanga.kvack.org (Postfix)
	id 9C64D6B05FE; Wed,  2 Dec 2026 04:22:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A2ED6B0609; Wed,  2 Dec 2026 04:22:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B32F6B060A; Wed,  2 Dec 2026 04:22:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6EADD6B05FE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:22:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1086440191
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:56 +0000 (UTC)
X-FDA: 85498503552.09.2B38DC9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 32775180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:54 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AR0pogh8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203374;
	b=7yh8YXY6JLFLMZvkz3e7dLgr+6GApFe/TEQ8wdkuc0fwpCmTXAj0kBbSABsqk41imMTNuW
	5q80hCs8zsDdDdEHDAF08euEDvVXUDNsxlWvyztybaw/e4JAlZOmwG+cTu+Dem4nOjKgQy
	qS02j8fsg9avcfiHaSXCi8twUix51ck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GIk1EOW0AURQ4jwAL8i2wGTJfyoG6o/wf6HpysY11MQ=;
	b=lAIllQ8npIgow1Eaj/T9VG8N12+/uuLQLQQ8CxvGnPMa/X7w5FMmLsrLJiSGvgRBoQ9Yrr
	kLz0tQsa0bZ8SbWzVK/Ono5MXgFSbG6zuMP+BF5p/XsrkS2eyeLo5iPWfo7Eb1ezofhPX/
	IsNi2ERsYEPxdyD2a2PASSjwB6cIV94=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AR0pogh8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A49E5626C9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17BA1F00925
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203373;
	bh=GIk1EOW0AURQ4jwAL8i2wGTJfyoG6o/wf6HpysY11MQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AR0pogh8p4pXn/oTPssqArZDFgB1C4eNZcLvqk/qVeBqJCe+1pks631hKwHF4tfbs
	 xMtaK4XEflYTmuFD4vx/EGc1BenHiwx7WQIB6rT12VlZMNeiIlmDTUwnbP5Sg1fJYl
	 jeIudaGBxllTrBwBknrm/Sg/mGVD7qqs5BdkBSXuxEhFVCQlgfhHraRVz+OgZ3zWg1
	 8SL0X9DCJpbBFAguEP8UY5UXjjq8UUJzZxS7o9F2KebbwIka9jE21UA4ylPkRiRFr1
	 IZ8/9kUf2V4bHTffvGTzOamyAI5qh8Anja7cO2nKAPjUpLx9NctDcHZXGxXY9qQsMx
	 vf9mS25oCJnFQ==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so1353109385a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:22:52 -0800 (PST)
X-Gm-Message-State: APuU4Z+PZN+4B1foRpJgXZ2U7lqAa3Mqzl8AsGA4HvjLQ90Qvv1RJ6+w
	aXLSBT1ODYyBshLDPhvLZaMumyGe1VlHS0bBfWZmc5D0LCB8Zum1ddwEzyx6+Ld8YfEIEWHGwzd
	/p13IfSs9giJ4J9jp3AwGausCKM/Fx3E=
X-Received: by 2002:a05:620a:2a12:b0:949:7497:7c1c with SMTP id
 af79cd13be357-949bab5ae05mr6849232885a.60.1796203372359; Wed, 02 Dec 2026
 01:22:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202061720.284064-1-baoquan.he@linux.dev> <20261202062040.284330-1-baoquan.he@linux.dev>
In-Reply-To: <20261202062040.284330-1-baoquan.he@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 17:22:41 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yLoRA8LFfiA+rtH7TSMUSNcE6cz9t7ZayPcWUitmU6Fg@mail.gmail.com>
X-Gm-Features: Aa3M54q-2adpIWe2whzcwEtbj6XDs_9pkwnNXyaQ3GGckrnFeyID19DHEWc72HQ
Message-ID: <CAGsJ_4yLoRA8LFfiA+rtH7TSMUSNcE6cz9t7ZayPcWUitmU6Fg@mail.gmail.com>
Subject: Re: [PATCH 4/4] mm/mglru: stop counting isolation races as
 PGSCAN_SKIP in scan_folios()
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, baolin.wang@linux.alibaba.com, 
	hannes@cmpxchg.org, mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: dug6b88rxpnauktwz8a79md4t6yzm5it
X-Rspam-User:
X-Rspamd-Queue-Id: 32775180003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796203374-910515
X-HE-Meta: U2FsdGVkX18l/Qo5Z/Cz2b3fRV+k6aRSOUpNjuZWCbQ6Jx9DvQv3qTXpBWq02kjO/AoYTnHbxAMv+zEX6wIkzbgR8Q6Ps+A3t1JUj9omUvWF9lIQ65WKhr2ElESp+Grp0DXaKGxS2D6tK1OSPGGNge0fov+xuyO3ZmFmO8kjjBLOZifI8cbP2BCQZhUBuxJD51hDfdtCrReRkOx8OyrjLs6BaoQOtQO90MJ1JUpml7C903zAZ0HqmZDcmNCeMiPD1EG9DQq4oS0Tkwmu7OILjaAssL1toxjWEPOjFV+Jm0nrQ/eRad6/T+vayQaXZqTcxUGd2LfCCto7Vq4DM9o02x60PTuFDva8j2j2kWcH9Hv7ClhZ83o/cibrmeTNIAIyvHME/qmdIrF9sFzOkjDZu2QB5hDtrMU/q8YlsxTyn2+INMj5eprSdWh+XoB1gIsWw5ZjEwJBY9nRrdv4TU2oclCc9QhZwWHBjjBeVbZtszoUU3YScHsJKSELBFsoplVguZpNKlumrxgpazDNY0NkPpT2kZtRrc4Ly2L3QaigyWCn3qBIKqRYepRLTHbDb7F3ARI7Ibmm2sJs7/cALkU94+6PKYSu3PAVU1N0TJfEI3Hn1+2A2PEKvCFf3CbHRPCd4rYVNVsYV/pRfmxXMckLpQOtM5XR1shoDp/RghO+bOLJHisSdVeDh3SktAzhpn/WuZaygqICx9DPb8D23RXMfoUZ+EXkXOiptyMp3nr6tYUwRZucNiUIvWx2xUBiJUHePI6PWQ66B/r87V/JYaQ4a3Bi3+JxkfdEXQ9pxtKAvEPGzRCrGJGUFBXsphqHaHEe/T6ELNssLPWgR7uwCjO5D9pe93tuNjNKCdZ6ipjD3yg49G4INzZS4+5oXm+hEk5f56n3UphNBs9WwmlLYFyGhT/6o/u1XgE8ZlSFFSs2+Vb548V4ZyfiDwUduv6YCuC5+aMDzisNeQBGrUf/7C+
 k6tF1c/u
 TxG1a4STfNFG9v47Cd3dQBJh8E/FLoCQyzERAEHnHVihLAcG1WO4TOWipQxe8qv+rL6yg9nWz8aPXUm4fsAQtXBKmwhvQAF0cSfFqLSnEqk5HinR3F/z6kDf9caVGGJYNLRoLafM+EuVCcD7E4YggEoMhSs33ljUxIcKu+Vwr7cSR5xgxm+8j0c1TVy5oIgDe8klHqNXLfvN5mqb77N55Nz8Tbp8RpM3asI3JXguCsXIfsNbTb8F0xk6uHyFVOOK4sY35yXKdTCTsfCjjA+enfe2vLnT1MIMZyZ7+5Ueq8oElqzUDmuzMA4YezePIy/YgkzDlqfwxPbBWegfjXF0IjEGTcn8gbVWglcFbggkH5ToRUGXb2Yjf/LpzPJYdEjM7AXr/FYcSBKsbcodrQ/CEtv5FxzNJYyUfIOcPHhDts/U+Ynj12cr7niEvlvvhYLEplh8w7e+fTFUli1vwZnzqqD4OavY0X4eQMO+uV2tuzaOMkmXdMt+RBv+iWSi5ewvqWF44DThZCBLlMGmSCpETp+fDl6lKRh7z0h3VMEQikNmaAoEI8/6EXhmOhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 2:20=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> wr=
ote:
>
> From: Baoquan He <hebaoquan@kylinos.cn>
>
> scan_folios() counted pages it failed to isolate because of a race
> (folio_try_get() or folio_test_clear_lru() failed) and reported them as
> PGSCAN_SKIP and nr_skipped.
>
> PGSCAN_SKIP is for pages skipped because they sit in zones above the
> reclaim target.  MGLRU only iterates zones at or below that target, so it
> never has ineligible-zone pages at all; the only thing that fed
> PGSCAN_SKIP here was isolation races, which misrepresents the counter.
>

Yes, it doesn't seem particularly useful for MGLRU now, since we have
separate lists for each zone, whereas CLRU uses
(folio_zonenum(folio) > sc->reclaim_idx) to skip ineligible folios
in a shared list.

> Rename skipped_zone to isolate_failed and drop the PGSCAN_SKIP
> accounting.  nr_skipped is passed as 0: the field is kept so the event
> still lines up with mm_vmscan_lru_isolate, and the races themselves are
> transient, the folios go back to the generation list and are retried.

[...]

> @@ -4947,10 +4943,10 @@ static int scan_folios(unsigned long nr_to_scan, =
struct lruvec *lruvec,
>         mod_lruvec_state(lruvec, PGREFILL, sorted);
>         mod_lruvec_state(lruvec, PGSCAN_ANON + type, isolated);
>         trace_mm_vmscan_lru_isolate(sc, nr_to_scan,
> -                                   scanned, skipped, isolated,
> +                                   scanned, 0, isolated,

Maybe we could use this argument to trace isolate_failed instead of
always setting it to 0? The tracepoint is still in mm-new and hasn't
reached mainline yet, so we should still have time to get your change
in?

Thanks,
Barry

