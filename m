Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8ED1606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nptwuTHv
Received: by kanga.kvack.org (Postfix)
	id E09E96B06E3; Wed,  9 Dec 2026 23:54:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE15E6B06E5; Wed,  9 Dec 2026 23:54:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1EBC6B06E6; Wed,  9 Dec 2026 23:54:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AD8956B06E3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:54:12 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3C8E580619
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:54:12 +0000 (UTC)
X-FDA: 85526856744.12.3A3F3DE
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf12.hostedemail.com (Postfix) with ESMTP id 586F24000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:54:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nptwuTHv;
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878450;
	b=icRB3Gf8Liudd9A70jULbqEqkLkQIM7WyfN/ULi2FQUCeFxUaz+Snhg3PLPVBMZ2RlPI+j
	XNIYvd0KNCju40CESNBdRAnJ/l5szQyQVFKAUbq25953O2hZHGJLU/HWNs2WxO7+owdaeO
	LHu+QMlSBNTj8k5I7ubPqAVVPavKkfY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
	b=0SUJUzGVdcbkFEP5e25e3lsKAPVlbyVS6wuY/0kCHeyBRYdz68UfSz1uHcCSYgoA8bhKKk
	Ya1VacSZKyRNC+X7o216tfbK1uOwy7YJqyBlWjdQhRcbWFsqIbPhK56N8TPLKvMR1N8MjM
	A9szPloYWV7UvpUE7ZuZLqy/2Cg6mak=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nptwuTHv;
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so321637a91.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878449; x=1797483249; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=nptwuTHvnlF4qYCSnluMxrisAjhdlnQEINJXttwif0w/vKASUR02KNwq+GscIGh8jM
         RrUX3jmsVO6tpPB45+r6t9P+klkZ+DVv65B9zszsGZbdmrjyoSY/e1HjfkZ59gdaV4ae
         r0M8OuVXvy6ZIbv5yeYHVjpclXXEm4OHm1dBLU0QaIcwqXl/iTctQXQV5clR2JxzegBB
         f77nRrtDgpdE9lfoyIyUS2GH5a+jYMC+6Bs/Mp1k3ZkQbjLcON05sdO3L9frvEZrsoPU
         yoxrspzxoVXTVU0yi2scENeCQ/pRw0v0m/HRRuPfUgjaLdplQrRBtQYymqddLDaDiRIG
         jumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878449; x=1797483249;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=SF7TmFa5LpCWnYSFJxBAVSm1h0yB2BxL+BRWc6LHU2pnMWJZNsWqaTlHXkAz5RHswV
         xc6F8MfOv0RDW/aIa9IVbsQV3HcUmlvOAkwJKyFTvbLc5bLiyptqc9yKc3nG2bJUzX21
         qgYB1IJFvkR7Zb8lqmY80zYbmR9o3pJ8RnEGD3ULkNGWDoeaYfGmxt4S8rlnWF//Dqck
         dO5PvTKV1dk0WzxiTbOIGKsqR+zbYTTje4JTCy0tHKWe80y5y5uWbnHcwpTrXgCL92+P
         RLjWeSXkwKrwHgHmR0cFRu0/3d6SMBzvv/vCMdZCpUCD4s+DywA5+YLSKcfTC88DaGSP
         L0Vw==
X-Forwarded-Encrypted: i=1; AL+hErH8hcDGLl8ipmx/1wGppzYKh3HO+0J9iIq6H/uMvBj8FXB9y8Ve77qZ/44oOmySKnXG9ZBgNa4XoA==@kvack.org
X-Gm-Message-State: AB4q+uEL4tDjooxgcJonub00Sjq8VW+u/4VP+fLOhnThPr/Bi9pSfXYI
	2Lm0GIHsZTKRSEGN0SOz+nD5oLXsFHEje/5aneeuIH4GdIkOKnOH1HaT
X-Gm-Gg: AZFdTZePpAKRJ9JdVq7LHPBcdJ25jvPRQp1wvjyUCecQwzKeBBidC7yrvQSE5XgingT
	UWn2pTK0rjw2i0pHPbjKbRrdB3UW0b/D1W6WIDWZ5VJWfwTdH5DlOnkUvebFWfHYCqGR/N3eUr5
	VkxgtSnZh61/GrCU/SZCmZkcpnDJFFBrT2lLTD5HhxT0q6YIqTYLwgUr5Y+H+YNqe1HxQOgKVZ3
	uQpnkfdXmR+DKraAXGONv+RO1DlNnughVAbCzd6U/Ei+Hv4S3E+J5YNZXB6GleRKbbsGKwWo1s2
	lG+hfNNKakb+elr2B2TuHV82GLJfvsGeNKN54HyD4YNs9dsQ0o/fN4+nFRK/NDvPmmHgxT08miK
	D/snoNk95jVZQVQuxlPJlaTih/ljqoVVsuNNrCMePOeCNaFN4MLOnYzlxX2IVML4AK9YRXzXzgs
	P3HHZFvsH4GMOaQO/7CmhDdyOaNNHJBGom1nqSWRX4WoVu8443UYQ0nvfb6muVcY9Sz4QsCRnfT
	cnt8mhALYm40cAer1yRedosl0Z3rIlPwv4Joeimjo8Nb9vU7AZjMC/0mEmoDQJ9RP18fr4PNfLb
	gBSozLho3nnHddO38Z4wNpvi50wK1m0aBDE4jC7wcBERF9H0czufgfv5tZaO3t65EkIGVET4ubo
	PxlOsGafo9kHIb0C8oGX+SdBz8djC9aCJmrErJopk9sOTMprEZ2zNPln66tiy9D0=
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr4563855a91.54.1796878449039;
        Wed, 09 Dec 2026 20:54:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f99b243sm904074a91.4.2026.12.09.20.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:50:30 +1100
Message-Id: <179687823067.2.17019287329055344427.b4-reply@b4>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Ackerley Tng <ackerleytng@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zhao Li <enderaoelyther@gmail.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-debuggers@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Omar Sandoval <osandov@osandov.com>, 
 Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: 586F24000A
X-Rspamd-Server: rspam03
X-Stat-Signature: q891roqzb4jotn1uk3kcukim39mbreha
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796878450-901195
X-HE-Meta: U2FsdGVkX1+/j0TKwOh/ojwFeUtZiksN8vdEq4B9aGbV9HsEqdLaGVMZV9+OEqHMPii+actjc0NCPoV5YISYVgN+lbmOc0Lno6bvNu+2bT5LYofOp6iTnz/ndzff5PeqfWnFPWe3QvVwv5KcUHOLN8vtEoVZYYFRYvZCyqZNtdjWeHkMfZD12nWutygCpsGl9u4o8ehRk43G/5L6McvinviyBzgLpuzOuVSBy6sjoop2anK/1+aIRlpui3/SY1IWXEoO4O9qfP20DKjHmBP/UA/81unnBh/ZU6F/nLB63nyru9ubIDCWyy+a44IfERi6qfKGc+oXrzUmLDQvS1j8ix5yJQ5fgCSuwmZosRNtrARgv6ZT+0Jr+qvgy+gT1FpS8SNze6jO/166gb3NpvSNlXZgeUGcE96pK15PPCHObESQE+iSQygB3dVGaYBA8A9KIjjcru4cEktqy0iIdSum9ROjOKcBUsc+ICOz24FbthbIo/qZOPLUJLOfFnBv6AxYjM7s0B0a2nxBFlEGVx5oHq5VLHTQMmb+egTXF+gpTUHvHuouTgji12ACCP0Rhh9JvEuuW9dyHs7zH2U2l/AuWK1QR1r7FqfW31RMHiweP4287C5clTYX7VH6R5imS+bilXeGkZ61WINMukNlzQey8F9c44sS36+KoBB8ZoiPzJFdf0WxYmxFVrJdbGYisSXjXvKXuXkp4Cu5k7D18EJXKBeTbL4Zx1nvzsPRd4WBGDvTZmfp589WTSo7aDfyku/o8FvNYUZ24sC/icdgzUnCF36orAFbRmDS839zg4cNBG7Dmx9lLvbhv3T8NFHDI71QrZvsUcaF12YCP8jEMgMr+BCT3KXvLEf5HU+wMAKS8+INGS5qxuVgXq0bCLo459fvMTckD9i4rx32AeIIAnaaYkhfR6DXeuOeuVevK0rD1tJcT/Tk9zlRFRq0J7fllUKlO+Y7nqV1RylRSSJVQbW
 22HZf5Ax
 VG3Qmkcb5jIMTKn7UJAcHntc1B2DtBVwr8qotAhSwxyURo/52aW8d/ShEbUzi0jZcwHQoG2x6Fh0gLDVOul7nvuzlDLNfzwboqFQVWUu1AK5KJjb3xmrG+ddOCj9/Jm4HYaBTmz4CVHoRL81Xx6TAQzXsndTOgLv47trwucoF507t3hEAMHbq9VtbsphSkuBKiTZRcJf/bdtzpBuc5wnnOBdQQeWr5v1iv6Iwn9/RVL3jnpTUMBWCnC9kI6zvvctVeAMq2pY1llM+nxdiZNiNEWYJ9l1haPUJV5UUBgUH5xe4jZOiERLPpRccL7VcGbfBG2jU4usgq6eWYjpI0xtjnEYfYZ3VYgpCKe8UdIf2qrkXFrb++IDTjeMlGs03wqUrc16eOmcPUdb9BM/9o+C8pCGIEBkk7UfiJO8E+voflJjyjuZ5ziWEj5pSvDB1GH4IvbSuhnAEh5wfjwGR2kH558XpXILAoMZL+kDOGfPtiGh0N4YVeBtFJe8A7ugJAfZJ9NxLg1KlXrq3xjqXbBz/ClSimhD+PKa0TMSttGrFvw80enWYSD4XOfuFObQlFTAnlUBYGXR6yuaEbUJoFG35pi06wO+5uMu7weg2ayqx8jINDgxV20G5kPvqhqqpbKyBB9jABs2PbaEhLAtqkoGm7oFT8qicqngj4wce8csgHeNa5/J6S2w3OCooUHH8Nwt34Z527FmhyIeUa6Od6CqaaxzS3l2aDlun9A3Naj/9TrL+XLN5lsOlUDaTxbAH9ncLLhW6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vlastimil,

On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:

> The "below its minimum" part was a kernel bug, not a normal state, right?

Right.

> Will it be still useful in practice now that the bug has been fixed?

I think so. Even when the count is right, it might be still handy to be
able to tell which file or private mapping is holding the reservation.

> Which I'd say makes it a better fit for drng contrib directory, as we
> discussed on v1?

That's the part I'm still unsure about... If only a handful of HugeTLB
developers would use it, IMHO maybe it won't be a good fit for drgn too.

> Yeah I don't think we add maintainers for single tool/ entries, sorry.

Ah, I added that entry because I'd seen one for another tool. Some
guidance on where these scripts belong and who maintains them would
help here I think.

Anyway I'll hold off on further changes from now on and I'll wait for 
your opinions to decide whether to drop the script...

Thanks,
Aveline Noir

