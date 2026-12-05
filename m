Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5205F606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZkmG7FK
Received: by kanga.kvack.org (Postfix)
	id 6D8CB6B05B2; Sat,  5 Dec 2026 07:49:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AF4B6B05B4; Sat,  5 Dec 2026 07:49:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 578306B05B3; Sat,  5 Dec 2026 07:49:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 376D86B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:49:04 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BBA0F160358
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:49:03 +0000 (UTC)
X-FDA: 85509909366.23.94078EF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2DD8C40004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:49:02 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iZkmG7FK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796474942;
	b=mDfUAhnTkYhRK8onoDEcuwQ2Mub6F3ir/V3vM9PWpw2gqF0aNAuOoTp91x4xjHC1yQeoPA
	OR7JEy39eMvct8spRTgEhFfq5rqDMDqH/pKjhdLcr3WYpw9DRLV5Yh3MARZ5NjMLLkdQyc
	PA55h196CiGiIH7F6lHMav5Io/x15og=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796474942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/KVWyFF9Pybuo2q6P5Xjnvk1iS0vA3XyWq14TW2nf34=;
	b=cvr7588d0ko7WokUTUqC6dAa7g3lrB6Ef0p2d91Jfl/fOkIz7SnFoKWaPBodlt3IkAcLSl
	Ux1SudZSODLw0k3gidnQHhl0KXKoLctU/KE147pbXG0LluucN94m6hRLee+vz+Cu2pnRqy
	OxpYj7U43aHK8fzVtpx8MgRToRjUpeI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iZkmG7FK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 661B660CF2;
	Sat,  5 Dec 2026 12:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D1ED1F00A10;
	Sat,  5 Dec 2026 12:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474941;
	bh=/KVWyFF9Pybuo2q6P5Xjnvk1iS0vA3XyWq14TW2nf34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZkmG7FKSRxbUxntppuwB7Sh7XHs6NjiVUPVb3b5bYiU+kn88ndEarmWQZwzLD33o
	 S9IY3lOOJATf5uduEF2sSwCGRVU4jhLk/KHR4zpBM4211Wu1gkN0hgP2E6zxQIot/Q
	 2NgUZnY6NQKOWzCRlhTeOghr+xY/ZJ/8tqRKk7HZt1wsCbUunwMLQgjg4uGXiShYYK
	 5MqFTrgK5NLuFxpXHY9nVlbzh2swB/pPtLI/a8DoajgGZUkUmld4K0K01Gxy+L4zW6
	 davTSdIsqFEYFAIhmd9R3MqYMKoexMF+vis1gioBINeTug5SmF/K5hVIvEzFCzHR2T
	 hVlD6NtmNZQGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	akpm@linux-foundation.org,
	brendan.jackman@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harshit.m.mogalapalli@oracle.com,
	linux-mm@kvack.org,
	ljs@kernel.org,
	mhocko@suse.com,
	surenb@google.com,
	vbabka@kernel.org,
	ye.liu@linux.dev,
	ziy@nvidia.com,
	Artem Dinaburg <artem@trailofbits.com>
Subject: Re: [PATCH 6.18.y] mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()
Date: Sat,  5 Dec 2026 07:48:50 -0500
Message-ID: <2026-12-04-2-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204210556.47905-1-artem@trailofbits.com>
References: <20261204210556.47905-1-artem@trailofbits.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: odwy33akfkm95b953aotyh5j7wr1x6gc
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2DD8C40004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796474942-244460
X-HE-Meta: U2FsdGVkX18cVPiam9XvadllN9ikUeTYIp0m2IfezW0qB9CF0gsig9wKbK3Z7J5WnxeKuQ//XJmS8odcnutj7EvX7o0YD/LAt+806ZcYuIR/6OB77Ndy3l8gRxbB2hR15nC/MQ5EMr5Rg3hHGvhh9pC1y01gLfDfIlk5dqk9TIvUkb+Z1unF+GYzmvOm/8g72yF/bDfk11SLDhbJe2S8Hx5UyURHm1PsS527TBPEHgd2e/ZRnJZ4sAQIgMVmdE7uzo36Zmp4SLRFzzJefA4Z73AYCEC+2FP37cFJ8EoN9kDWKtLDI/aMUQ1oJpi4uoGkXb7uSJgN64hUwcIzs1hEkqLZdfjDdf6ps2eP4oVK7NwntYdqBKCRS1uaHVwhw2Dw0ivSbUflhgIk9aGtBkftA2hmySushEVKrXuyWNgUH2CLciYbXz6rqWhRD0ZaOjNzL+f9PDWbRnqw3M51pQouqmpueIo4kWXgwgueS2ZLedZ99P56Bzfl/hHVFpoEeRUk2UbKFwQlJfeKjLqRMBUbBwnmZmxoLhunu+R400RNTrmDFOyAfz/VPd0B5buGmzFscfvDiuBd3uB+KNHbK9joFvdmtPs1bsTf6m5MPlz3Dd1xdY7sF1KDIhDjEAqiMBwa8M40QDhefVzs3zkKiBmdWraCGYPLopa3cBHKYmFxBGnIuAUM1MfqTPscoofTJrzmTanlcjG9q9lLwVp2yiPsR1rnD+NbyqOWoqK/Z+W4FrFnXm6ck0DqaGP1S5ZjibFIiSMp8sOgcmDvjkZqX3dlw0uqmST9pVNmAE3tiV+60za4gUnzRaeQqOacs5rZK1Zsa8TE4KGVYvVxXsZpkR+yd9FFI/ygFbYJi7yTniLuQv+QNZhqKavHeb1qOgQd3Dou9OAKI5t8kpdxkmw5jqq0yJzdwonecYkkuQSNUVQW2qp8LaK9zMD3EUnvs7E1j8oUo1s3pLKTt/Rm5mQ0+c3
 rgNEZuJm
 88TWs7oTSHYIYQQFvXceNjEihhWdjSJ9DY3C+ymQfIeR+ZaoZBpGveKFF0CHn9cWmoj1001NwlZb9C/Mnn+YafGrzJTgOUhNEkbuRI848O8jrEGzxct8vEJu72Qivb3HUCB2NkKsPNU0mYKNsnpkons8k1ZuCA0X4A4HGCloFrUkWq8SyoM25Vyp+OSIpYOWkMFFlevtSyTW7zNY5xnrjtwfVp4ulCGZEdR8qDvVRxXtPZ80ITBG7oX9826S6T2ivkMMjisP0g0LlQowo4mAWX5VHtNkuZTERjIqwdr8TDbFCpDFMPnRvkaz2/FsqOTd8iMsBJqo/nwcNvgJEAbpZ3wPodTN1pWkhRmYo0EORv2L8siKWSVLI7zSeiwriSMwD4oZTwINiqWAAGImj7RnwtoECXZgXy/BnSJux/bIGTIJR83K/LZTibXeVNgK/ttgo+i5qJhrMyYM0PhCkZvoaAtkA8vMiL96MG7XOI0VR17pmj2Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please apply this 6.18.y backport for CVE-2026-93216. The September
> review dropped the earlier version because it treated ordinary memcg
> pointers as obj_cgroup pointers. This version keeps the two encodings
> distinct.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

