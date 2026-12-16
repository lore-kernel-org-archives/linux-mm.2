Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5EC9606A69A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dob9NJda
Received: by kanga.kvack.org (Postfix)
	id EC1C26B0647; Wed, 16 Dec 2026 15:09:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E72666B0649; Wed, 16 Dec 2026 15:09:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3A066B064A; Wed, 16 Dec 2026 15:09:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B03886B0647
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:09:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 400231A0AE0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:14 +0000 (UTC)
X-FDA: 85550935428.16.6D81BD2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 7ECC31C0013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:12 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dob9NJda;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451752;
	b=2Sbcq0KQxgKXEZapxMeybhRkLvZ6xmxhhnIoOpsDwapsbV86U0Jocnc4rH7wKM4gQg537E
	3dKavNB0vZ7Lm5M21FBLjnDqw1UJUrJ2B5eK5G1cmLPSFFZjmWeB0PACLBliU+qXwRDgJn
	rBYu/tweU9eqbFUHcCJWgUaWOSc7Jfk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UD4ZM9kKny0C7zlBgcY7o9+zb+NvUnrXDjHY9191xco=;
	b=ZHYJ6rUBfqsGIXQhnSF2gyPerLzSfPEnOSbXaOcQ2MrEhrra5b7G26eAG3mymp6Ep7vtFX
	pdlfuFoiua3Cnh+JzA6mVNBlFTsMFMoljlbLXlS2XvV/yE2NVR/ZTf994y2Ob6Z+Q5M82q
	ZsnoH1ZpetTiWCiy1dU8jEO9yqx+ZFY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dob9NJda;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00E776111E;
	Wed, 16 Dec 2026 20:09:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D221F00936;
	Wed, 16 Dec 2026 20:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451751;
	bh=UD4ZM9kKny0C7zlBgcY7o9+zb+NvUnrXDjHY9191xco=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Dob9NJdasl57Kdx6gQ/8qxO0TG4EhWF5M7ldCUxzUKVbDtgk+C2hWIX76VgSuUbVu
	 +H2Nm6Bbb3QOywX0mu1NvtKVf50o+8lYgntVZs1UpW56yKSRoOy/gSXV5bEzFttFPT
	 cWgaKw9Bf5luxdagRJ87SAruqg8mEWP4pirxJxvz46efrkDwJa7Ox2n6yQZ8CTy2g+
	 X6lxnbsifUqrGIYK31L19Vd+abWUGcjCGn2rVaAVhXgPD5eHxOA1vEEiaefeWQg6xy
	 Gn7u5x6046b8SZ/95rLZRyyhgD2SMwmji30kVxsUgxvXBTzyu/M2RtFUrw7r4PbXxq
	 uLGhj48eO+cDA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:23 +0100
Subject: [PATCH 23/28] mm/memory_hotplug: abort offlining when the system
 goes down
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1620; i=david@kernel.org;
 h=from:subject:message-id; bh=ekgQ+FkUGCu5G30mvV7zBSBs6JjiKJXUUTEjlW4oe0o=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUe69o9L4DX1j7n/F4mw19nr93uUtgiaPmnfHLfD
 C23+a8WdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRJ4sYGXZKW+WxyXPOn59s
 MUm54K3JclUR+VvfJEW2TJabufeD5FSG3yxyCo+qMtQrU/xSNqsFq72/Gq1l2b7IxJTvqsChLuM
 zjAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7ECC31C0013
X-Stat-Signature: b1szeoczdf4qn8ierwt3comutxyonfwb
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451752-537627
X-HE-Meta: U2FsdGVkX1+lChQLg1bBpXLTWmKFqEdbbwG0mUT26HmR6Cc/RSd02AJuNXaeIV7U/3qu71t3gN+pCWY6M+sa7aQj9uu7ZbNJJ1hMT9AiTpL1q7VC9tk4zQyCf+zeWnJ6HML6oke7t3SvxxWNol1lsQSTCeGawnwaFdbWS1+I+2JnA24RKLhEJdSWODlHRpdrwdjMqjSDHGIK1uao+Pdswlvg5pVwzWzImAyexhefz2pm4jXxfxeQch4OX3EhIhriAC5BbYEkgOnKh/b/+xLagRcKzSdTrUgU1wlfJ8HU+ZCCRAFxr8hQSIBrkV4Zw641b2l3CZt0VYxS7r7fWMqzdmt608cMvWLu1HqQ9DG+5xP7pUUfYlUUit5mNj9CkH1U1VSkqBYw2y7Sw5kxY3vLNNnELWrwP6sdBq+a6m1oULLGjM2GFJyWKqMMn6btxMw/IGwEfMr9jYXfL2Gl25II3dlsvcgAzlhwRhGTRIc/Z2gRs1kPy1mTHeEAyeANlp5ox83/iThG1lhbG6MKwaPI0Hk45X8tXGgsXTp7Kjm9fWYy6DvmVnkcUdXd1krJhPKBgQvT2aa8Z2eyrJ/Ueppn90r4T7TZ9gFA1ojmdEqhylQzq7v2dDpKsrvGaTQBMzXy/hP1YkzkgJUqBNZIw1Vmu8I2T9z8H4geDn9PhdMKPesBbZdILbcfYqD2lvWdbbhzeUaysRWI3vtcvZy3bMW1jDWsMOh49GNjRM/bX5DfAqvmVyrx+QjvwSRy2HdBhUW/W97cDb/YI7xE9ryT0+aDl1WR5hFMwxlCd6GNNjriQ5sj3uBAEEzKqyhYPO7zicdzoi3vzh+qqUDzfDfD0NQc4ydzgLKjF+pEqpQF0j5WpARYKxEUCklOjjdccw4m3aEH5bqHuhhRdQ38Ed7wOthOh3tWSA3C+tBCRp8USnKVFhRMKTReGIlHQtZIhOeQkHnn0WxntRaqhHdFGbjKN90
 TQsnzH+9
 17NvyIRkHNY4H4BWhSvwCfnkEjy4K9o4HBIH1eidpliGTAsl9YKhoutdkYRdVs9fzdxUOWbx3b8HykLW6zixrheXQVq8v81OGo7ey0OPa2UtlHUSQGQEYez1uSWv1ONa+oLhwRvvKG3MI/2Z1I4besJNStrP3Y4flcCnIyV0tOzUmeMr/xeNx8kfGc8KlUE9o6aqZQTl0viPdq5T5+OVt8Yn3l0zC4NHYsYCpFjBbKXavvTVQXoSit4KcuRlK2Xgmt95Rp27Ssx58O4zkvI/opiDGcVDGGyTc/3P1NE1Qvar37R00YdcQ/JjeJ3qXDF6CHTT3tNLzLMACvFkruVGz8CrfvzBJbthqiwJX5xD1My8lfNI2IGclJta2yaIVIPZu/cc+QKtgNltt7NBzDcyyqAUvrR+vZvWXdNUUlfq3nTg4eALNwzGc6mOpan2o+OZmS/3kGIYESTBIUltLDY4s3Hc6+5F/Y3UYnQpeZ0P88N2PD+SwCYHRyKgNPRPTfc6UhjHZZpUsAUetf/+iOKfOCa1yDmKfozDglPkmJjQlRukSFtgA6TLygX1h37QKJOGT5lJngCy40yByb7ohHDpzkjmNGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

offline_pages() runs under the device lock of the memory block, and can
take an unbounded time trying to migrate pages, until a signal arrives.
A concurrent reboot, power-off, halt or kexec can therefore hang waiting
for that device lock in device_shutdown().

Offlining triggered by user space is usually not affected, as user space
gets killed first, and virtio-mem is not affected either, as it
fake-offlines all memory before offlining it. However, ACPI eject and
pseries DLPAR hotplug events offline memory from kernel workers, which
are not killed.

Let's fix it by just aborting offline_pages() when we detect a system
shutdown.

This has low urgency, as we haven't hit it in practice yet. No need to
CC stable.

Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory_hotplug.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 2db2df0e70fe0..a1c4cc48e2176 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2079,6 +2079,13 @@ int offline_pages(unsigned long start_pfn, unsigned long nr_pages,
 				goto failed_removal_isolated;
 			}
 
+			/* shutdown may be waiting for device locks. */
+			if (system_state > SYSTEM_RUNNING) {
+				ret = -EBUSY;
+				reason = "system shutdown";
+				goto failed_removal_isolated;
+			}
+
 			cond_resched();
 
 			ret = scan_movable_pages(pfn, end_pfn, &pfn);

-- 
2.56.1


