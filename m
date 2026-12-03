Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D81D2606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9XZbmKF
Received: by kanga.kvack.org (Postfix)
	id 0BA2D6B05BA; Thu,  3 Dec 2026 14:59:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 042EC6B05BB; Thu,  3 Dec 2026 14:59:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E73C56B05BC; Thu,  3 Dec 2026 14:59:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C5A876B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:59:55 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F3DF3A012D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:59:54 +0000 (UTC)
X-FDA: 85503737508.02.7CEF8C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0FA5F1C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:59:52 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L9XZbmKF;
	spf=pass (imf20.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327993;
	b=1EtYWpQC0D2i1hUFkzbhRPixwKZAxGR5jN+Fv6zwAzPc0lHGVxSPPMSCea/Bp99+dPchgD
	F39Tdi+HFwv3BTTErstKCOyrmYbTzhwdaQxLPxnL/2G4hlVSfQgodgXGZ3unSrc5X4x9Yk
	rIuvQyTR3MNpgeODWFX80WP9yKqoT6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0sIceae9xwdx4wrlOf4xaV+WbXFjgXiNkfmgluFeEp8=;
	b=r+ftA/u1O5Jeyl/3XBQNwmGSU7Cd4zX7RkQfGttnlJa/Ru2ui0tX8v8some5PdxHABjt+w
	GoqLvy3zrV0WMXsVLEZI1fxZpHIcSlmp4ZrF0EUyKNaB3RSJQMWnj2WHzv8HydotMdeUOb
	5fN07ITdIl/a8oZ1uNyHSxbepK2B6Tg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L9XZbmKF;
	spf=pass (imf20.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64D0C44785
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:59:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B581F00933
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327991;
	bh=0sIceae9xwdx4wrlOf4xaV+WbXFjgXiNkfmgluFeEp8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=L9XZbmKFEPNN6i1+dEpT2rSffIfIln526IH4QuJmdktm9qH3kXcwYtbfkS6OPbxbp
	 qMtbfXsMdwYkOzsiP/3ZXO37WSYgB1ffNy4z5OFAryMytOPpLSA17sX5P59hLpEA7j
	 S/3TpANl4V5GxgyhLeclKjuYoMyKyimVJZ/tj/sC2WeZ58b5kWJgWxyI2zilEyc/MY
	 oJlMba3kr/LcpCCCTBvlKwDgooLFdNuEuPC4jWc3e23fQiMJLFe6UddaTEpz7Mo1BH
	 ytSniHZfwhPc8hNlBaxmMEab15KZJxVvqsrGPVbYNUg4FHog8XHzO3DKlySjJpXppH
	 nHPDnzCAjajWg==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so43637066b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 11:59:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5lIX91RmDdckdRc+p9u48LzchHHbijdXVUPnD05hA1uVmXFI4IXdLwwV0nWXwjOEo1/eVG65f0Q==@kvack.org
X-Gm-Message-State: APuU4Z+2bxbLcGf8Ti6rmh1Avtpl7f+O6fi15b9S6pNhNZHxaVuAXQQH
	6Pof/TEIa2sek3A/vUk0KwE37kNqYe6BUBVAZLBTJ9xMJrPHFFo5RBUO96gCBsLWPkpVjt1Z3ml
	6paUBJ4n4uhZkvkT4dFgtuqPyRQWI4SfY9d/LXLjvhQ==
X-Received: by 2002:a17:906:c114:b0:c52:490d:70e0 with SMTP id
 a640c23a62f3a-c52490d75a2mr266525066b.37.1796327990808; Thu, 03 Dec 2026
 11:59:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
 <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
 <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com> <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
In-Reply-To: <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 11:59:37 -0800
X-Gmail-Original-Message-ID: <CACePvbXWTsz_Hscu_BHnf_y2wFykG1RAdsw-HpP+QP8kq7fwGg@mail.gmail.com>
X-Gm-Features: Aa3M54pqPNAtjLOgGP-i6jpF6BGaHLacx56uTHYH1rmn0PqXejwdsXsvscLVzJ4
Message-ID: <CACePvbXWTsz_Hscu_BHnf_y2wFykG1RAdsw-HpP+QP8kq7fwGg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: muipadg9mzcwsahreni7xcmfj69go1r8
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0FA5F1C0008
X-Rspam-User:
X-HE-Tag: 1796327992-983927
X-HE-Meta: U2FsdGVkX1+ztGIrD7QUwAKe01CNSRwLn1pZBv3KXGEVja7Pr6L8yKBeKRg17KNTfcrWQvvwlXBIOhfzqWfGUGLo88ONaMUrwBcFwqhf/lKAXPbp5ZZS7ESzknGEStjnSpiN6F7h8XsP342s0zGohFRoGZ6MNKhYHD7n4ZMuLwCSMqnk9tgSC93ABC0iEqwNmcS8u8pFAGfLtV/g3rUN9cu75VKvqnpFurHqWBD2FK9B4YhhDUQpnC1OdaTzaMjYRKkthpuRDrJIAABBmKdAnBSeyHcT7NEH97cl/608LF1h4I0YYgvFliBNR8Hx7z4mJ9s63gJso7SZDykhVaFYBPJ1dnfG009iY84/DGTq2K+av/cRr3n4g/USMh5rFLWsTUrKLLoPueN/rHuSJtu55EyltmlTobcZqi8vsevDDXJ5KhPVJJwsWVbZE96cf0XPe9uQmAJll9w4ZLJBmt7WleVIQBBeSHgGehLvHsCEoLsKlBCE6Mk2gwH9uaIj6roPvxCBoYRQ4oOJ9YKP6t6mApnVoGZNkaTn30vrfvwLc1GnUHliPrzXlDIq7et0yr5JLdlhXTPUPMuhhqE2aP6KQFrNY6ffoz2hOmmc3O28lbuNi2fVZtiq0w3t5ZpKQvqaLPfwnfXlFpjAipfXXmCrW9dEKI0drvx9VmG6jbvCTb4UnvNmN3KOkek3qWd4J99X74puO8Mbx0SGTti7FQgkA4o1Q/Pa+9IlqSoDQ8ewyHi4dtW1Qq9mP4ltSu0U4Tk3fPVNRQmsvgtO5TcwopHyR4Qd8Y30jLr9Dr3n1wZaKwHtEjaD75tMX7IqeH5N53H5w8V3o1Yo5dO8gTqf7nEb9NZe2RuF0pWWGMnUsSOM5NKgUDgUVeArYzoehWM3UY0mVrIdDLuiDziqJK8hgGag1u043AKXcQgnzRrNjne0oFGQ94NOiLWKuTBMmvi9iJMddazHshYmRkTWaKvAjcx
 DJ0gVc6x
 Kpa3Qc8tPFZr/Q6H74Y571DBHk3Nsif5gu5dL16CR+/LJ5uFs6+2YS4/6R16gKMRY42VVGoOnZgCFhKZ+RP7uskICvKqGizcjQlnGMjNlcsHBcJYitx0A+WJiy8nBzGNreAXOfbItnDRcwBuzL5SlAhIgg8Xvgv0ZJDExG1FG+g+TotUHHTNtSNMHXfbR2eHAxGUKVn/qeaY9nrIQKWb1Chj8w6aiqnJDjgLWQBOP6qbvA/xZEEe8gYg6UNssteTYcZwuOVsVFHTC0qi1MJpRBdrQtUTHxW1aFEZhei30/aiCoR+OHldY8z4yujwcgH5X/EMaFt/10M57ZgAEqZhCKh9hh1A8J/8Tmv4umqfeU7O5AqQKvadKqnUJnfVYeT/KEnlGeKOSa6kY2UAsAjRWaDe9TcWyb56yNzIVcb7oTP/4HkA9a0oDphc9WNuwxfQcAsd7Hlp+D5v8qM241NS/KWnNyQe4zoNjVqzQmpbs/oZX/iirzPpvem9fCcudiSqptgdvpLCPvRdRsjB2xcfL+xRiZi/50Cb73Jg3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 9:01=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
> > Previously, I suggested reducing the zswap entry size -8 by indexing
> > the pool handle or something similar. The idea is being pursued by
> > someone else but the review got stalled. So if you want to save space
> > there are other low-hanging fruit opportunities.
>
> That was not stalled, it is already merged :)

Oh, wow. That is great news. I somehow got the WRONG impression that
it was given up.

Chris

