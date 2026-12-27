Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EBF1606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4BmiXi
Received: by kanga.kvack.org (Postfix)
	id 64E366B00EF; Sun, 27 Dec 2026 14:36:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FE1F6B05B0; Sun, 27 Dec 2026 14:36:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 514536B05B2; Sun, 27 Dec 2026 14:36:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1E0F06B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:36:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8025D1204E1
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:36:22 +0000 (UTC)
X-FDA: 85590769404.08.8D1C39A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9DA51140010
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:36:20 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fu4BmiXi;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798400180;
	b=fOh7P2Ir/eAetZCzMKelPx7ebfaEHV0C+ajjm2MLK8CvlIozUwixszXLHI5LXRr1ktOjOK
	QMvVRMjESXo2GeIFnYQL8bWUtQAZnnvmo8FEMYdGCG9eUeIbeFhfxQM35LIISmZ7ORJJ9f
	gB5RF2v80hwTMdbABThOdAARNd++Lno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798400180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JzBJurH5cGx9dJwOgqHMGl4cHjvcjfnBjWZO0c1u9MI=;
	b=yxZoBvDuQTKDE8mE0R4swt9A4DgkNwy0H87B5NG9Zm8LbFAgnCT3OyTsgglOgDtCDBI46G
	8SWoQ6dD0g6j36lv40oQtcOuVqxv3z9kav2IFGQ4EqEMicts0i78F1Swv/de3SbnTK4rky
	C/PtTEH/6Da3PwFgLUqarCOLI2dpfV0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fu4BmiXi;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A4B360E17
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5891F00AE9
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400179;
	bh=JzBJurH5cGx9dJwOgqHMGl4cHjvcjfnBjWZO0c1u9MI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fu4BmiXi2rVdRoSSK7IXK4mWZ7VDwMcZoFUZigGFZK1ssf5l/sgigS2CThWH2PAKb
	 yQvApUUxKP4XYqXZoPH6/6uunQwSfi5f19FcxoZc2N5iCYlpjrHbIO7aXF9fzHgTzk
	 bmP8zLFTf+wtdKCBSzyElpIBrNxZ7DwxLKZ/1Mei3dPVbi6sz2a505kalKwYNfHNI9
	 H165QMApEb25B5fXd6eRD7ardgC9YZ+4lMDjFArKSRevS5krL1c8srvK361n36aJkR
	 fcsZq66ijtNteXHLdXEc0rDtGmg8eIyduhNSDzKTnqnBgTNmb/qkVFvDaqdPH9PiEo
	 ml+3FBm647Vcw==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95275a6db79so497950185a.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:36:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFPu0Sk/sSCWpwdN6dppBOxPwcT3zvvwJDmCb5K9xYYN4qUqLQxcSQGemSfC1dpcuSoaE86VInMhQ==@kvack.org
X-Gm-Message-State: AB4q+uGOYCBuAXI4kgt+fikYH3StcAXlH8T28650x4L7gI9VxyOUa+q+
	cjsEmDf9M8HBTD4RReiqScyXDGGOFva/HnL1Vq/BSq2K0bw5P9JGWlSn3DmplOvjbWnR0fGy2zy
	Hqb6VsdGBbhI4zjsyDu9vDN+I5xH3WBE=
X-Received: by 2002:a05:620a:1a28:b0:949:3ec9:9d6 with SMTP id
 af79cd13be357-9562c8bc995mr3474687385a.43.1798400179170; Sun, 27 Dec 2026
 11:36:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com>
In-Reply-To: <20261227122107.169580-4-matthias.goergens@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 28 Dec 2026 03:36:07 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
X-Gm-Features: Aa3M54phSNI8W2KeVRH4jsKwnwKlervdaV6guGSedYF7CTjD-fKWrCvlISy4Tkc
Message-ID: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
To: Matthias Goergens <matthias.goergens@gmail.com>, Chris Down <chris@chrisdown.name>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: si67zcobcg1rijhps8zfqep91xn4romg
X-Rspam-User:
X-Rspamd-Queue-Id: 9DA51140010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798400180-701898
X-HE-Meta: U2FsdGVkX1/VdUioOhDmw/Dg+5IbwUSuTMcS89gPHLesDF6nf0wZGCAdXkmr+Uxdx8DwgWNj22SmZiJwi1riipMc274nJ5SV+u1145CNPO/ITlPRQ+XFqd0b3Zknwz3Eu5R8FsnlNd2yLMiEQl10leK/eRK55MC4K5V0hTlcldSTkwR4fjgiB6oN2kMNaPWr05koYmYTpIi5q9HKR9ccmZcK+8/LJHDgB//obfpmLh6kI3CnP0VEt3k3/omhgEB0Z4HaGGTzIj3BKqDhl5zVRMwpzVAakkTD0iiWoDmbM5AbXAlLD8yyorIc53eIK/1Cd55/M+bLUK+hX294teuzIZuLp8XSK8ci9GxKLw5rgPrVqkNbx4jbsVPrUbuHcP2gLP8myBGCPGtXLS+a0fFPsyST2h2k7gW0OAcKiJZpYreX4rA0scRPhqJQ4rh7xTitTOd8Va6zvMN4CXTW86PiwKGdwyWCxKlEvsxwG1iQalpzJ3suMT9nDfIhEE6QOOtz5hhDpwTMrpTpraIeNTqVVBFkP5i8LWUcnljTNvFcNHs3IQkoPXlOEK9lQ++BsglQ+oLGNqghUCNjFs0YY+Pr3Ay+y1/U7MR4nggD+0pMradDd9Rf+GLsc0v6A+9bYQuFxeEyLQ7s5kzL63lFdGZuRLatwm0QGytu/NveNOVR2vBpoERNIvPMKZhqyAcyq7BNAfSS20Gkhze+102DTT8aqoEntuSwnflYvEMB1IxOpKjOULfjv69A8rHncqyVYkUI4cX0Jb1nSA9UF+bxkk1EQcyNk8OXLtZya8/aoWEMe5fRaTbqo4jGmwfl2foBLcD2Xr/3F/hWE0ftnuzUgRpWZVJ7tvAu3gUFq2dit0AswZKywmbheKwBEWHdVuNgS/2gkX8d90Uv/CT36jnU+ZJHgSvB7jqZZisudwzuyMaDUit9EvOdFqFOlafGXm1l26APLW8YkiaWvZ7CmHf5+U+
 1RRlFMEv
 A4uH5h1iPVnWuN+P874L0mXeuGw5GTp7gV2oVNgL5x9U6G2JCmtB/R1OfX8onqtowSRBEVeaiRvFv1LMIMsVrTEUXF2bENy2suqczPM6sf2auUA35qswS4E1Qg8N8ns0wogZEWwX6WyljTfGtxbdAD3z+oDn7p7vwPygjCM3td8ELf5jhG9C/PeQYC/m7VO1uEMGw5bb3ZdskAjb/4NUUIMLUy7pOuBaVAr31fkehkW1P21XqBsRFqnrVE0n/H/RKzoSnzFJ+ir9759LWmZWUBwga3yeNrh+Twk00CRdN7bmlylxr4LEUO4VeCli/zz2riR0BVl1g/kNXcAM0SLH/GQ7MeDZv6eUb6PXePJSZ+70+QSXJOMiw4hdaTVf+vGEaI1SlBmJ46zbkHHqQXZmv5sbcg6XiqcNlI9ENgeAmfr68HK4UkayuWXaONdvcfd7UExmmF21kucVeGsS4n05z5ZfDuNJdyHG7VReD59mX2LZ+bfbM7X62HQ1buC2L40I2dekz2pKYaxoSmFb7gKT8/SL3Okv3L1x3URHI+Ba980xAmRJnbCelTmYVcr9Mi3a44VReAv3lT/2xft32ieAkho5cc3D7M286iGxEvzv/w2ZyV76/wnvf/IyhBIYCjN/wHnplRTpehImvy5RKn0rUn98mMJGkFr+fM0Dd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 8:21=E2=80=AFPM Matthias Goergens
<matthias.goergens@gmail.com> wrote:
>
> shrink_many() walks the memcgs of the current generation without taking
> memcg_lru.lock. lru_gen_rotate_memcg() takes a memcg off its list, puts i=
t
> on another one and only then advances memcg_lru.seq. In between, the
> current generation can look empty. This is most likely with a single memc=
g,
> for example the root one on a system that doesn't use cgroups.
>
> If the CPU doing this is a vCPU that gets preempted by the host, the othe=
rs
> find nothing to reclaim, go through 16 rounds without progress in about
> 1 ms, and declare OOM.
>
> The window is short and hard to hit. I saw it once without a delay there,
> in an emulated v6.18.71 guest: a task gave up after 0.5 ms without having
> looked at a single lruvec, with 158794 pages in the oldest generation and
> almost all swap free. It didn't happen in 80 runs of KVM guests without
> this change. With a delay of 10 or 200 ms added in the middle of every
> fourth move, all 60 runs without this change ran out of memory, and none =
of
> 60 with it.
>
> If a walk finds no memcg at all, wait for the lock and walk once more.
>
> Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
> Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
> ---

Nice, thanks for tracking this down and for the thorough testing.
This seems to be the right direction.

Chris also pointed out this race. I wonder if this addresses the
remaining issue he reported in [1]. Adding Chris to the discussion.

Hi Chris, do you think this could also explain the remaining OOM
issue you were seeing?

[1] https://lore.kernel.org/all/aecb4711f69942b318211b87becbd12accf42f87.17=
97540904.git.chris@chrisdown.name/

Thanks,
Barry

