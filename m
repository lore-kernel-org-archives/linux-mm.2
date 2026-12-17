Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5AE1606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPHFJ3H+
Received: by kanga.kvack.org (Postfix)
	id 8A37A6B05B1; Thu, 17 Dec 2026 01:33:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87AB56B05B5; Thu, 17 Dec 2026 01:33:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B9BB6B05B7; Thu, 17 Dec 2026 01:33:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 171936B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:33:36 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9F8621A020F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:33:35 +0000 (UTC)
X-FDA: 85552508790.14.083F5B7
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	by imf08.hostedemail.com (Postfix) with ESMTP id E569A16000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:33:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HPHFJ3H+;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.36 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797489214;
	b=sjwSGqsVF8a7EKONs+UTmPDloaSr/0p4kbXLwwpjhSHlUxDj9Se2Ad+yRcmI/bcSUMXKtR
	acpJmKpwS3qhZm7bfNtvwbHHgHeBhhdTgDCLQZQjzOJXuUWMq3gNbBFpV3S6zRLuwvyM88
	8UWuWj5Z1lqpsyOj1oqLKZSyO5K7THY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797489214;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
	b=Py8WxMOgDRYXWMGf5SBRzeQ9xfjMMdEQdj0Cpy9+gs5fpAsBaQursuey9hS4V29Ey/dHzO
	iujWYV7WrENHliBO8ALibQzF1BUmOvE06FVfw8pP1mWmZh8OEQwY6cwxvfCgiO4WmRDp+F
	hJVHQIN0oqtIeWf//wb2pgO3z79zzDI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HPHFJ3H+;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.36 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489210; v=1; x=1798094010;
 b=HPHFJ3H+Qb7PcUjDDq1hJWD65jCeDmBFpFnkz0pfWcBE+p/mOrkLaXl7vY+F5IOPwgk8AypO
 ZQvzGHuw5dpNxziHfmTaIrFlM9a/ud3/ShM1uDgDnKml8UskMGkO7xU5A1ahV8RBOHRCeFxaTzm
 svt4d1gRO7ksEJLvK9e5Cg+Q=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d4f48469634382fa;
	Thu, 17 Dec 2026 06:33:30 +0000
X-Mizu-Trace-ID: d4f48469634382fa
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:33:16 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <52BF283D-AA5E-4AF0-BAB8-6D73F3BBDC39@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: E569A16000E
X-Rspamd-Server: rspam03
X-Stat-Signature: 3jyxnuzy6ykasj5zqc3tjdbhniy1s9sm
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797489211-448711
X-HE-Meta: U2FsdGVkX19/URk/6Vm+ImDpMWQQAHxqpwxrMekcXEYJffXW7UB5zdqFO/qg4jJAZxqsSRjpHvuS/R6i7JAvvPtLgaCsIVrHFU6A3rt/A5iK+/liiEkTXY0HRwFfH94mFIKxcU/Wtxwrnqfe5CDgi7R+k49s1nt+YypQdj0YtzJvkuaMd75+vn+t7/k+XtoBupUNksM85yZn/AinPM4oe+UhUE7kRdDNG2R07v/Yfdt2GGK22iKmx+w1qxAfl1z5BlCjmbSndfJ0MLWnkWtD9kgj9Risz18u0HvFwkJZfhE9euJrf8GyQJmqXC0s9fC/62W7zv/rt90XCU0wBTD8cv6henzk0uLfx5mUlUDyAiPf8Bj0ZzqqrXSBuUkgfsw08hNG2jT/EN2jLXKm2Dnly0XL5jLIhtVAFOthQq+F6u51dYpLzhmohVwRuy72rRPEkEg+Fq12Xqu5Gp9944as1jFOnMtDyrKwRtFli32jQE6vaDFzLXXrUiNywDAHvkOTGWIfJM+4RUT46tCK1ehp45zDhwZgykXQ8pGJzeHRrmMQ5/NpCuvO5+7GqoVP3ohLhMfE8Xrjc18dTnIkKE9YqVXJkkeacy0M87jdVJH8/KLjGbJux1gU6gsR2hv/aAGsfE3gYyP9QmqDXP01fIJAYtnc9LnK9M9sPKGbHXNPDmQnbcNsnNwbRlyCquMkHnZkhWZPcijmPn1m463Xt8r6MqHXdG0S7YfdA2AZX0MCJAGHfREVw7ib74nLy/TITK19SuR3qgCRyICfeC3DHLYG61vS0DVN0k0V7v38ZqlHOGvWni8WTWjBB7M4DXxIpqQneDO17v9VKWPgZpZrxO2kiPEVJnRyuFWPZ4cIL8upAixqStP/JmvJUuVROBhn2y3G5oLVpZJ4qNXPbOYiUKuWLFsOAlR0qZktJ0HKJ18gtpIcJp0qYZvkvNm8LGh0ZhrW9PQtWT0gfPKxGUzGsur
 8ObnENxx
 kDV3cUNRkKmfPHEHJJscQhhMNlOTtMOvcLSXOVvhyQhbFO3DWAApe/05SJlCBJe4BVmYxyeYFc95/RNAlJYwaMyLu7UCOQkL3wLeJx2OXx407JknAscdebV1fQif0A0OelfueB4DM60WFLNYFJqpoFuDg8cwEt1cPqkY8OeHLID6h0Ywjq9AvpaDHT2/Ys1Y7LIDNhtlm7G27iXYgRX9Vw9DbUJQvJjKert/LKikgTEjTY9+gsV/+IUYkht7PdgD0CyuZNkwm8ehowXGURGDRCEKGW09BF4Z/V/1fwbvXhzXfqpUvZ5Uhvo9TbOuoF8NVduPOAeoXW6bGGzcCn757QZSEe0x1W0QtGaXwJAeS1ZWGKDqdsrnT4zbKKoEYsKwvOUwpeosDnoU13XhWCDCYGSjYf7Q1oybcVDAZs7q0I7aEjK0PoA2Gm4CiUdYBt8w7pgHxiOWhJbP2Gw7s3hfz1GkspYdm9nZNEBsP1MB+NGsf0/BuvPTyEfG0e5MMbWwVAeYfAABq7yLIM5ErGq5EUk3hxVEhtwD6npch/mn25r00LatjP3i61OQLw2FdzwGy7cL67wdGcsr6WiNRjbGA/8514HtS70xrGwhN75CBtcPEcEslZ/biZ8+dhg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> When device_add fails, we never release the ranges which are allocated
> by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap =
and
> dev_dax, but not the ranges.
>=20
> So let's explicitly call free_dev_dax_ranges() when device_add() =
fails.
>=20
> Fixes: 6268d7da4d19 ("device-dax: Fix range release")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


