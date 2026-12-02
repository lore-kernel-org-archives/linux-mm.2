Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69DC9606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:26:19 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7FDB36B05D6; Wed,  2 Dec 2026 11:26:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7870E6B05DE; Wed,  2 Dec 2026 11:26:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C4F26B0614; Wed,  2 Dec 2026 11:26:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4D3236B05D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:26:18 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1E2171C21A0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:26:17 +0000 (UTC)
X-FDA: 85499570394.03.24744D8
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3D7FA1A0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:26:15 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=none;
	spf=pass (imf19.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796228775;
	b=mQVlN/5+zHzUw3zAV4pxojDBXrtFaB6PsvYw6EMt20l/CPV0oW5YMm/FJDyf6SBeuplRRO
	H50dKNiIfT0nsYCymqNDlYfdw+sdTTUpP+5SQPCZHlWVn9MQ0whicNDttfnjKkn56wWtly
	vsPwZ8E4tUprehZJsyvlD/gOKA0RVBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796228775;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T5WnMxjLN1H+X3j1LrPnexJIyDupQ5ZYeClv6FgyFE0=;
	b=G4drqTfQdJCnm6AasVgmYz+yYtL+sSECxZYR5ctfu4WXjyXp9RKNvv6HFNwmCHrh4cLpd6
	fybp0PfnPs1GK5TeOi6OCDOSCJxSCoIeuBOziCdmgAN/2ltyqVMwbcwZeY52jJ9X72+w3B
	TjBaEiHYV6kHP4mjZVV1AgFnRwTbVu0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=none;
	spf=pass (imf19.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1468B68BFE; Wed,  2 Dec 2026 17:26:10 +0100 (CET)
Date: Wed, 2 Dec 2026 17:26:09 +0100
From: Christoph Hellwig <hch@lst.de>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
	jack@suse.cz, david@kernel.org, axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org,
	jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
	ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com,
	byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com,
	matthew.brost@intel.com, ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
Message-ID: <20261202162609.GC4653@lst.de>
References: <20261202142513.2951661-1-usama.arif@linux.dev> <20261202142513.2951661-5-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 3D7FA1A0012
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Stat-Signature: jitctajapca1xczbp1mbcsrhshtch4jf
X-HE-Tag: 1796228775-363299
X-HE-Meta: U2FsdGVkX199O1q0enUcMG79Z8FJV3LNFu8czCQBF5xGAJPok0bA6SKa/XJXvfcmgw9BF9NGoi3olzT+PwDvG9WyJE2D4ojPky9LMjN1Eig+xR2CvcimedoTDJR9pY4dwfTeEEk3TAqgQIsCF5fNGxS52/HaWpBW9qYUVj/5Qci5f6BDM1JxFoAwtojK7X51PsL1Ik0cyvDnTJllNKf+9KOkJV881goMLnnl+fhFgrmVY7olbPeDqWARwsL/d5tsd0y6ix7Kmhp2Lvh85Ad+Iu9ya3fY3uaX9Cbt0eeEYVqoMgJ22qzNgpeBJv2pNm7xQgaCnMNtkAIk1S+7pX5JMObFCUdi44jRwMVvg+NP5wPuy4CJHocEBUp7VT9nGKa6o/jxd7oX96Zc+4VECMQZQN46k121rZqTrRKhP4ENXe63ziIcXtCa1sumD4Cl8ozi4pIUCop2ya1pWqKo5Jj8wSSlaJgZVxTneQv58CkxJEsFrXJRd6qCRopiXZ+Uubm6bPXp7gkT3jE21Z8p1tvC4MOl0ZMqaW3QoIoI0B5o/7BswkqqkWGCXOMVewi8aDnAk65mLkQkk4GrR2m5BxvafQiznACzusn+/ICrw3RzDoRVsNP5trztFCFvpAyrTKj0q2cOoJ09RaDOV/SBQIHTL8BUlNODtg/oo4hk3+dEHYHk9rOdqEXOjH5ZmEWGVh5YjMsAoBerBFmROfyl80iIQX9KbEWl9xGwS3XAod0H4Xhp3miwbe6bYysKiHFnUKIydciQu7UrwNewI5cW4EjmpXGsdqB2l7AAbadtAjN++CqeWMXwjP4qS5ZdT1R16m2f1FKBs/dyr7FY70WtEPflNj7rbN1dfPjEYRDyQSZUENVrxYgn/vpFOYpBPTycnG2QmgaIxRYOSZ7wDKQbWVPAV/a/mOq7EAWr5Ej9pva1TB4UDv6HLKhcyFiRlz2M+0/BT26aunhkcnylBjxNImc
 sBzCjRjx
 aiQ+ueCP/c37Fo2ikT8wqhF9Zx9ixlV/lDeHdMgst2OZ5Xh1OIr5HGT4I/yRV0m14q55gBXjJ2aa0LUfRlGBPcX6bzsreOZvZIPxjLP61fuXu+fezGEYRrWVNHjKn6WfEhRvnczrOfRuZsXFt4QDzNBPsEHVPDZk+rktQ92TJWNW+dFGCqkxd9ifiKELpKyNnrcgOoMDxT3pGCP1U8Yv14zSsKxHZeJ3ean3GEW6osj9kWazrgiTXYB4HS4YytO3Fw50M4E2e5MKYTNk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 06:24:39AM -0800, Usama Arif wrote:
> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
> under writeback when invalidating. With large folios one writeback bio
> can hold hundreds of megabytes, none of which leaves writeback until all
> of it completes, so on XFS DONTNEED right after writing a new 256 MiB

s/XFS/fadvise/ ?


