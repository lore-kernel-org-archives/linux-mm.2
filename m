Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 971E7606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NO9VvJu9
Received: by kanga.kvack.org (Postfix)
	id AC1766B05B9; Fri,  4 Dec 2026 02:48:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A990A6B05C5; Fri,  4 Dec 2026 02:48:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D6976B05C7; Fri,  4 Dec 2026 02:48:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 857A86B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:48:44 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E1442A7958
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:48:43 +0000 (UTC)
X-FDA: 85505523726.30.7C51D43
Received: from mta1.migadu.com (out-32.mta1.migadu.com [95.215.58.32])
	by imf06.hostedemail.com (Postfix) with ESMTP id E15F0180003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:48:41 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NO9VvJu9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.32 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370522;
	b=WP4oGRBS1xwSn5dMWeo4tKTFu6ocE3TlBWGMaZhmI6LpFZ8FWpXjK2Nvwm08pkrDWAToaA
	U9HEqAp67U9FHdyjQIlQ7dzDFpLMT8tpGja3kMeRdg86Y35GWoMOINqa/vl1aVp340fXiW
	9xi5dB4otQp0CW2XP6HYFmAdSgyZdyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EWQuh2yx8XO6U2tEIHeEeqXSioB0mx65SjbINMX02n0=;
	b=datZ7J6krZXrQkatdIfUI23BMQMkz7iRAmJgL6X4UPlIf03TeVRZHx2986Hoh1s0UbvsJQ
	2BhYWtzn5bMnEKAbubrNQSI/ouy1sO7v5RVCuz5Usjjc1M1XemWdp3Gg1Mm6yfs5/xCVxn
	UK+2z2MlxRBJVbqURaY0KmB1Knu8ALY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NO9VvJu9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.32 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ywp95w6ofJO27xw09yA7WJaaPY3jYEsOHWW+1one34A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796370520; v=1; x=1796975320;
 b=NO9VvJu9GCkQXPV47z7Qnuxfc08xOyi7uUNxOl/E6ZxCqFrCHv9RHxQpSCp5zn0eUtUxQpOK
 U9YiMWapx/83VrGbNj2IyO2/hOv3C2KvAqeIMBm9HehbdQpnKSscc0oJ2TtDcvE6Y/4lfqbeRRu
 4zBUWp3gIz1UXkkTyjMAoZkg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e7397fa1234faa40;
	Fri, 04 Dec 2026 07:48:40 +0000
X-Mizu-Trace-ID: e7397fa1234faa40
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Fri,  4 Dec 2026 15:48:33 +0800
Message-ID: <20261204074833.29701-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-5-songmuchun@bytedance.com>
References: <20261201115651.3400202-5-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E15F0180003
X-Stat-Signature: asbjb9ebq45bbpxk1i9rbj3igxqmxeei
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796370521-552506
X-HE-Meta: U2FsdGVkX19tffj/kW5AbF5NZgmuXqUTb/X9JpnFx/Rf1iH4fWkDjqWQO34lfVOSGLbEb6JYf/1mo4HkPi7JfyPvCM3hhJf0W12Z01q8DpuzvcaGTzTnkaEWBUpIYtLJp63hcLZmJlk2tewvhEGzlJ1xxUpMbLBjxUsGebSgQOJ5wkpQNKpnK1YG0dqvakYUVpYLg63HF6XJ8jdwBF/gDaI3ICS8y+W4/FueeSxq+/8+Byq4V9U0D+qwJTX98pGEgui9VSaBGLNiNyOtvL+6DGKZNvr5sz/T8ysK3716y3+ON2NUZgbY/KoWi3hGqe0UOJw4YWYFnoS92FxR5NcEUTVMfn2SFDgRWV1IVWBIRLsFd//R7dDSwgKnU3ErDXHLSM+0d63Nu8OL+GacJNj6CU1VBvOYhNQcFOrRF3hX5Fwy2qq+L/2ldkzfm2TGqyKqG/n1/x9VM0oqkCuyxIDX7UXFash6hoWA1w07ST7cMr7jdbO6Fray54shf9P34Re0xlQzC5R+NTfbuNp/ny/8ehfODrpyp2P3o+XLOKFkL+qKuv2Rk9ZjKeP+s5A7LsH0bDH7KuDtG2Id35DMngPZFODn5C9NKK7d+wJHwECzj3IX+hOsKGCpLkU5LEWUbnI+3IGQ9RUPfJzr/typZgIxSGfvyyJBcT5R8/UYZUvXoUsMox2dHNMur13l4Oy06F2RBysRgqP36UsvkaSax/Ny/yzfydSU9asG3e19qZiO0rneyWZh5iTc2/wIZy1N+TGkcbnU6xxEiKU3nMnT3uaICHnX2Cg7IMvycTokJV0d3fW8CnC1wlKPLB7Nj2TG0HOf/BrTr79AsetnOhMqnfHNo9mno/xp/K2Y6mwaArNBb766AUo/s1kO1XRavwe4DYlagxIaI4Ad6lzTjS5otHe4mRXpoy6H0SNf7Ol5usEDW3rnNbN1Y+7rD+bGu+qSRdOgOyMlkIfg7y/aKjipSrd
 gKbzyWfy
 VsCLki+RO5TnseO27nmNq6DrofESTuvc5gqu8DvLljx+srhyU/MkrJ9LV+WtO8L2cF0rkjXMO5Cc+U9CjeiP3tVA08juESeJF/RKaVawsloIzTdPGGnMvFSwjU2u/LpmAoArwP6o2zmDyg6JUQC4KNY6lIkE9Y5YLf3xlxxjDPuWxcb+V8UungebBDjPX6f+xSNCykq0hld+PUGRFaXP2B6ofKYrM5CYgyl4d8w8Sz2Exaj29OCVpi+L3dL5O38MuN876t6wgl1d+OSsXsM+OrDU+FagXl6ge4lHkGVW2NvX/HwZkBp2BfPtcINP+5n78XxNHIGTPA6IgpaPLT5jVnbJCkLGy6IsmCChEKHLv2LEEWptTWK/bPqSQBD9a2SAQp5AE2cFZNwgC785aT94WHpSOmrOJXiPr/609tkeANgKqgwTGNj/AhOVvQ8L1xYRYmsjCbyavY+Qkb0zP32++48DoLdkjApCwiEHiIYfrh/xbXwvQjt5+hqKxfvxy+ne1t+tLin9QpAYUkSfkC3mqgN8gbS78a5CHBu/97k0SlFjKQVGYlNSQA7+JZCr/72IuMEsjdRPJkujbryU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:48PM +0800, Muchun Song wrote:
>Some architectures can use a PMD-sized vmemmap mapping that covers the
>vmemmap space for more than one sparsemem section.  When such a mapping
>is created for one section, a later HVO-capable section covered by the
>same PMD can find the PMD mapping already populated.
>
>That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
>for this section.  So mark the section as not HVO-enabled.
>
>An existing PMD mapping can be reused only if it came from ordinary
>vmemmap population for a neighboring section in the same PMD-sized
>vmemmap range.  If the naturally aligned HVO-capable compound page spans
>that whole range, the mapping must have been left behind by an earlier
>removal path, so warn and fail instead.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Took me a while to see why an existing PMD leaf is fine in one case and
an error in another.

Ended up drawing both cases:

         |<========== vmemmap range under one PMD ==========>|
Case 1   | ordinary section | smaller HVO folio              |
Case 2   | one naturally aligned HVO folio covers whole PMD  |

Previously, finding an existing PMD leaf while populating a section
eligible for HVO warned and failed in both cases.

In case 1, an ordinary neighbor can install that PMD leaf first. We
now reuse that ordinary mapping and disable HVO via
section_set_compound_order(..., 0).

In case 2, no ordinary neighbor shares that PMD range, since every
section there should use PTE mappings for HVO. An existing PMD leaf is
still unexpected ... so we keep warning and returning -EOPNOTSUPP :)

Think I've got both cases now, LGTM. Feel free to add:

[...]

Reviewed-by: Lance Yang <lance.yang@linux.dev>

