Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52A94606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt5Q0pXN
Received: by kanga.kvack.org (Postfix)
	id 76AB26B05E8; Wed,  2 Dec 2026 10:38:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71B0F6B0614; Wed,  2 Dec 2026 10:38:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 631FB6B0617; Wed,  2 Dec 2026 10:38:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3CF1D6B05E8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:38:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CE6FF80377
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:38:14 +0000 (UTC)
X-FDA: 85499449308.08.0CE44A1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 18D20180014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:38:12 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bt5Q0pXN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225893;
	b=rNMkhqaNeVr0RQOX4bNxS3so+P431f3BHMrXF2O6UhvnLul4mwUkosK7MAm4HFpQ5glQBO
	dICnB+/i+luk4gr26rSa+UJaqvwdKGpHDbeuBIuivUXSsnPbWWVU0gpQt04WDuoZG8n2qj
	w5KIY1mGamaGpVyhrBZjrBJx9/bPDNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225893;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zc4ykUaV7+m7mEclu77ynZEBf0Y1VqfKDmLN9w1Krmc=;
	b=XaCrU5K4SndJrXppKGF2YezDAVmRv0XzhwBaPY4a8/OBWSsjqCsHGuCiP+EPIKxjWiN+p2
	hpl78aEMCibKTrB+pW8oMRM3ASt+xLyotYB2BoHsiZFanKr5Gail97friG8ijZ6qBLKCAy
	Fu9ePhkRVND1264mT+4Yp6juzznVrPY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bt5Q0pXN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 53C0962902;
	Wed,  2 Dec 2026 15:38:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBBD61F00897;
	Wed,  2 Dec 2026 15:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225891;
	bh=Zc4ykUaV7+m7mEclu77ynZEBf0Y1VqfKDmLN9w1Krmc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bt5Q0pXN07pjVLHrn9EHt1l28RcZqXGjTHhfSmbbhL3iUDb36z1LwI0mnkwYwv85b
	 UiYKR8/9Bt9/sP694qkvn3GZ1+9hSTpdp0bo2UEXXTMBd7tBQ1plx4J+CWruP70FR9
	 Tn8K1y51v90pEXtmmx4jxm3h+Tj1m6xpPU+u+qUJmxOBRXT8unzR7IsxQGdFHreQ3x
	 zeASP4IMCFb4EfIK9klyi29ENbNdMIY7EcsYw0dyshA74/MrhAZyMoNvtqPZC2uYQo
	 iYEo8o7zQC9wFrwvBsiXCChRGAhzsNNhM0nPwWKc8foMa86pynwp1iMkxReAvbxA/C
	 07Xx5LABRPmVQ==
Message-ID: <fa0f997b-589b-4329-9a37-4da3525f7c6a@kernel.org>
Date: Wed, 2 Dec 2026 16:37:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/32] mm: various (urgent?) fixes, part 3
To: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bt8yku9i8nxigaqaiwo8et6m8f4bjhyt
X-Rspam-User:
X-Rspamd-Queue-Id: 18D20180014
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796225892-831119
X-HE-Meta: U2FsdGVkX18jxCsJsus49emuu7GQZLMxIrJoZzdcoxdFR9E1wm5gj+T79oYJyh58u4xokSL8i77vhY5Xe6elFTPxjfD7Vd4uRB82PuX9xKZZrp9+9rINHFVH96C3D3IdYQh6dTxpFi4qaws8dRPGcyqt8dDXJeRgRCqqdYMIiwDUOXBOfWFRCN9VFLRWxh0kKHHY4I3UgEUsZCjCFPTsyNTezFVelDVrx6sWbXYQNVVB1QXXWiEzVLqE0GQv9q439ybRLboS07sfCMuS7x0d7tt6ECIOUR3DfEVlbrQwBcvQjqeVfke1pV+JzXj0OnYMA/EST8FnBnD9/lJh5/UqPqEn8JW7MgrX11xqFsfjM/2My3aJi7sUwM6NyYMhMWRlNd6PKemnvsw37Pra4hiD7zoklhHjgUzFYv3iBw8mDliq9epifgHTezO4VYiBvs86Olioei3MgDL97yvEc6gCiIqafRN7jEHWQbrWG5XO2XdtUYcz7xgXxbt5ZZPiJv/+pbTbvWWTaQL/1/rRDBQNQpcar96AErf5J6iRpymgHreCpTHZ6I8kxLF2PvzR+D9lHVlZW4QWFP1LJCEkg7KOa1Ng3WJRE8RxBKwtFp4Dtf3koKmhDM0xFxs9dcitzGg6NaPpZciiR3VeKFJMXF9Bz4u1Zgih3oow9n9dOOZn5H6dkKZcuBxXUDbxFY1gwXd4lImrbathlgrXuv55HXIUNv+XH742MXfujzmrbEInsCoSR7zxzIA6qlR+mOkNrFjqQBIxM3UHDvw+Now+Crila0OnO7HBscTichfKRhZ8qD9RFEOZIvwPmqv+SQsKo4UlogGxMK8pHOGJkYXnGokoS1wWDqkLCNTEo4vcu5DEcaXykO05pftI7e3h/rBkn0r8JENqMriII3wag+D5KZZLHzYp4lC7Z3ceHTwR+19ArIAPZfUDLDucGkJK9CsyCpp+E0u872q++o5iNnHmWWJ
 w8h3WiH+
 burY1BopdHO+nXXuJ7D14hq7F2Xd5Oo6u3cv23yltyBxlzzC4VSw73QTsflRWC5j4hWbxoROPmJ85bI8sqN6Nzg5l9loNx8Fda/9yvJQQl7oPWEVuMmW/zTlky42lh/095yR1xaovHETs7ouUKbnFS4+B4Mifz6Tz94o8UWUz9DBeJ6duQ/9gn0C7ifVma6vjjChaG1HINrejbUjb70QVjVVWbHGI0D3nrUQ7s4D3Tsspvf1GVRToyviZ0gpgBBTrHwe0aAAYAkPhxNNOwBYeRJCGZhY3c1MeeHnl1p5DIbY47tq2Pa4CuNpLftkg+eltEQlFIsmLvQdwOGwb/kzXZYzHA5OhOYkH2d5zLuMsFu+NbctvleEajUtelXM0AmqKlyl7T2DB/LeGa7JDnhAxLICq1aZ+pS75/ZFsbettUw1PHPPdi2n3uyi9aR257G69ICGNfx/gEGy5qCI8y1BYvwmIevgeCGqjnT35CViU+MqUb8xCA4Pw7UzYtvQoyqVY7Bb2ZV6BVE6v2UAZkZCRSL69tOWpU6Lg1oR9tr2f0sPUn23yFZ9qwacmFgq45SPhbhmdcE4iiSDHoFS37qY9cqaVDEuBrrDI80DW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06, David Hildenbrand (Arm) wrote:
> Hi,
> 

Thanks everybody for the review, you are amazing.

I'd respin a new revision probably tomorrow, such that I can get most of this
into -next early next week.

Review on the ksm + migrate fixes would be highly appreciated!

-- 
Cheers,

David

