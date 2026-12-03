Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64DB6606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=LgRsZtm7
Received: by kanga.kvack.org (Postfix)
	id 161A86B05B3; Wed,  2 Dec 2026 21:11:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 112A56B05B4; Wed,  2 Dec 2026 21:11:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0018B6B05B8; Wed,  2 Dec 2026 21:11:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C4E2F6B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:11:38 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F0E2A401DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:11:37 +0000 (UTC)
X-FDA: 85501045434.04.9459BA4
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5F43340003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:11:35 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=LgRsZtm7;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796263896;
	b=Gst9tR3QHcWN8+eH2BYNIj23MRNmcPzwkw/6WsDBiY4DGe6RasukdBK4kcZEZ8NZdSXTZE
	ySbnMJMZNN0HL9Is7G9g/OpzLwIvsVkI8iYex9bwnmT8GwJDp2NLPkGlhWwvxEQDoiKRGw
	/wnoaviicM/PJiqHzSsUYFWDtYvnlrA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796263896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=57kKBcydGO54UiP4YuEPnzAocY2xifuurBBUO3XZr/g=;
	b=76YpdNAqw7CCs/4dJCzvaGUhq0g4oiY4mLw2QcGbom78u32hyYOdEBdOglFnG94WIqY+Yx
	l+RPsNDjovVwbepkAWoqtylLR8XQX1aUiLYwf3dmzg5k8W6BoFYH6swpTLHCyGBCUC/npf
	IcDJV/GXnZyct6aa71Vhvp6horPlo/Y=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=LgRsZtm7;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=1; a=rsa-sha256; t=1796263882; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=LweHkTe977B5rcoUURwc36C+HrZeR5vH5ufqtWR0LlBeJVftjvZi6AyxQ/sHTbbjppq5H0piECojL9TW+HhxJbpG2FoErp14m/revVXrIM5nGPWSfcVLIp+WvI7cNvm1fPN4ZynI9f16F+tsCNB+Vd2Cl8wphzazBYM692cnoDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796263882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=57kKBcydGO54UiP4YuEPnzAocY2xifuurBBUO3XZr/g=; 
	b=EHeM3KfhOu8eWS6DxYBQ+K6gqH57IjbvqhaXvb4WEBTBlfQuLcGTCIvnClhBFete6LkyvKEkHc6Fvl/JWfi14EZSuJm2opHAEYnA9QdNpqjZeLJB9e0PV8zfg21zHpyw/D0R2KkHhJR7UWEnmzQGVHE2F+YMKPzSXpoeFzg/JPY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=LgRsZtm7BbqPKui9kZWFxU1LJ+JxsLM6QDRpaQWVH5WPdU+pGGphmgP6ul5W0V0Z3YIrSURrPGBdIdr3rqnZ2X6EGV31qBuoLlXrODDEEiFSBLYteXdjwm0qXnNsNG8Wxg7c3YDTEYnudg+O7TvdvW9TtJ6/FoDrxqsUsYO0+4c=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=57kKBcydGO54UiP4YuEPnzAocY2xifuurBBUO3XZr/g=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796263879751384.7589633284905; Thu, 3 Dec 2026 03:11:19 +0100 (CET)
Date: Thu, 03 Dec 2026 03:11:19 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "alireza" <alireza@asgari.net>
Cc: "netfilter-devel" <netfilter-devel@vger.kernel.org>,
	"linux-mm" <linux-mm@kvack.org>,
	"Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Florian Westphal" <fw@strlen.de>, "Phil Sutter" <phil@nwl.cc>,
	"Shuah Khan" <shuah@kernel.org>, "Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a239aba43d.2c9fa36d694610.2215667971597376207@asgari.net>
In-Reply-To: <20261115-b4-nfqueue-memory-accounting-v1-1-b9cc30819997@asgari.net>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-1-b9cc30819997@asgari.net>
Subject: Re: [PATCH RFC nf-next 1/9] memcg: saturate deferred memory.high
 page debt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Stat-Signature: 9u354d1eng6fgqr8hgqp3wkg9kwwt5rw
X-Rspamd-Queue-Id: 5F43340003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796263895-414981
X-HE-Meta: U2FsdGVkX18DtggU46asXbOAOtki1qHWO+Oku5lFoyCdy7rjX67ci4kjIbNgeY3F1seWWdV/KfwLcBIgD80CTHx4vE4m3Fwh9Nsx1ZxSYSWGMbsIHexKthIpA9ovKARDzo8aps4KAQBo0GqZRiNHyVVjf97gaknMq3OywS64L7f94dQu8gpSvls5IDCyqmQPIsYQ50QOZHOOzEnsrCHVo/MwVQuu8Dg7gLBWUEmiUnaVKlsiMWJ8uUl6Q2MYSuJRA1ECrgjDzdmVRuDKMwNrijbW0C3EsLwRLCVP7td7guWYWzz9fdcsGq1dZSzsCR1k1dyNrbjJvJ5v82UqG4Xd99Sal1pFNysSIaFEL+nYi4XdrPPI2rBIG+24b/vH73e6M16Dl1y/u/dMwim4Kw+C13Z6BDI78eF9pLWUUWXQwYxKgjtZ8f8v2bSCyqJGLJdx4PRaIbrnKRBix0WlA6sUFobl7dhJguqDArk70vmnu9qAUQRykoC8fowRfFZa3zA3bbAOCZdUlOLxLg+5WQcn4c4BImdSS/2pYP5LNXfqDO6puWcPjcLNylb1vN1LVLgFWa7wSQuDmA6gLFru3HQh2iCNxiPPhd16nM0sJSC4UIrL61W3k/1Fn4nxZb3ZRt8zzqTMO1f8h6ctOBJj7ZAAuE7Tf73rYobUfrmO0FL4tFZj1d2FRnXwRL85RQkFSQj1lO7NnB82Iy1BVhHTBbx1y+uTmK/voJ6OCcQ4PNaTxC+JmoIMMSzqBnqVawwzTKXftynfKPAuQGYfOixr6Yg+lOOMblBpL9M/m93VEp7pMrRx1bpv4HOSmt00X6N57azsK5d/tCH6sJDI/MraNJ10zIb8nfDj5Njo3h30oFJeHzTugEqyUprhAQU11fB1fxgobYhnYUCx+D5Q5YHPEet0DIHCFTMmraezOHfv1ABt0AUdJhZr6Lt8D4UhYQsBNFMPeffNciEtfbLyZgAesC2
 l08Cxh67
 AWZS+2fVEXVzcks7FAhY4vTYM08BjNbmG0UGeekNwAX2j3f/z278vQNhfG5/q9eMnXOYeCoHt8OqHzhOoZXmSjpDqb/hPAyqLeD0cMniYgUe14XcnciauDZj61+8zCmksa3i82DHEK19A+Gdran5okqGI95gJAnkUqstpq5N0y45e4mA2elBqXJMGN2S8G4iE9p+C134ATVgjloyrmMYZPfcKcwJpyTe4rh2IJW5UvSgZt+FKINIcpbkXdM0ruODXziC/6PIQ2J9gs8SrEKU0JJyAgw9iB8EGofOu9HJfLFnaKZ4AEF4seXH5H1KJ1iSJCUvRgjQdv97ym7VRnmQQOhoSgBmf69EC8LG4U6Ve5N/JDTvN4ik5sw6h+/mdjRoUKF2sm7M0cPiRQi9Jqhbw5MAM40FfXAZUG25a9ATqE+OV7TgS31vOcqvh5dNPjdeypQ4GxPMFhysLzSOVqJBb5mQJWZPStc8SqiwNYZm09+FK/oXFs1ygZRMmahw0CGbSnNU18A7f8bjL3os0dob5/teuVvwNPLN+CkkElwRUk/DRXocQDRvcWq+SoMkOMiPKsWGiY9cdO8T7MIXgueAjgTvNew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I found this counter wrap while working on NFQUEUE reservations.
My KUnit test starts the task's deferred page count near UINT_MAX. With
the old code, the next charge can wrap the count to zero. With this
patch, the count stays at UINT_MAX so the pending work is still visible.

I haven't found a workload on an unmodified kernel that reaches that
boundary before the task handles the debt. Would you be interested in
a standalone memcg patch, or would you want an example of such a
workload first?

Thanks,
Alireza



