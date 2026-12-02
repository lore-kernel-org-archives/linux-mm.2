Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E662606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRI3Q8rE
Received: by kanga.kvack.org (Postfix)
	id D9DA96B05B2; Wed,  2 Dec 2026 10:31:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D75246B05BC; Wed,  2 Dec 2026 10:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C64946B0658; Wed,  2 Dec 2026 10:31:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A40956B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:31:43 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3372AA7B9D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:31:43 +0000 (UTC)
X-FDA: 85499432886.20.533B53F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5C4044000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:31:41 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JRI3Q8rE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225501;
	b=Rv/HEixzWHtlilGF6sY+zwdYAI6kcDIgT5Ik3tfRfMYLDJBLdvDvb0MHA0GP7izMh/ecQz
	Ad+LsTsxTf0V5JCOAVfDC2pKJg2pxasxGU1dlaR0g9MMPC0EWJVr0zootk5hue6K0XmU9X
	EmjyMORfzYHGelfpLKVKpKhh8XWrD/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225501;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ENIUhC217ytplc5Sa/fWo6OGslU03R+YScs6T8sySSU=;
	b=kp5aXEEuL7eeRq5Y5sxS46dmZOCdjq+gB0oLRVlvmTYu3Su5i2AccTU0mmCbl4102FUbvf
	r9Vn3Y3iRf5gUS9gC79fyj0Sf3tzC+7l3EjqB2gUTC6fxe5wwTCefUgTpxCiD7kQrpf8vp
	Dk5X6/GYb8h2Z24lCMpAzQXeXdkl3ZQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JRI3Q8rE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7907044113;
	Wed,  2 Dec 2026 15:31:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7761F00897;
	Wed,  2 Dec 2026 15:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225500;
	bh=ENIUhC217ytplc5Sa/fWo6OGslU03R+YScs6T8sySSU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JRI3Q8rEvnNNMfVMap+E8hfYVXOrOCbgTsZtvBYlQFqRKE9iZ8XpT8Gla7gbw8aWf
	 IJTy0siYprdGKeimSm5xjCpxjiG/furlQrHmFlmMUkPitrmknxroR6k05Ty71PlZyb
	 TTMN7AjGy2V8VM+/0/krSfd88Bkyl8B41p6kAFQLl5C6fsdaiI3eXWXDh4605z/+R/
	 iPSSLBCK9wtTpxR21NDkqsxFPd210irUpGEucO+lNWtx0EqHy71CB6WKtjUhXbdWgf
	 pBmyLk3xU0mr2rnebJMsAga4XSdeSK6KEu9WG3mt2HzGQiuraFp89PNDdMrmFGHuuX
	 Zq8A9PZPi6SbQ==
Message-ID: <d643f040-29e2-4ef9-865e-af1b9f5cf76b@kernel.org>
Date: Wed, 2 Dec 2026 16:31:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Hugh Dickins <hughd@google.com>,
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
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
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
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
 <179613309561.412063.10046964756705914254.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179613309561.412063.10046964756705914254.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ubwr6gpyt5js1r3zrkh6xdireow7ptiz
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5C4044000F
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796225501-785087
X-HE-Meta: U2FsdGVkX1+8+DNmBHhhyF8gISVuWI1IgB6wFKDAREdHyV5Ge+eEdCelSAJnbO0XOR0uDBMrMWhL+fqynroHstPjsl8svDoXrc8kNpUZcBzMMePf2el5T45x3Bz+rWNcz+7mewF5SGHo2xUZh4jUya+slTEZwwl9w3euvPIHQuYDipOwoXHS3Dq/vZiYZ9hZsSpK4TwNcimubMMLosNS3dZezkEiv55VnwT8vz+2wt0IpQ5Qas69biONk/RfvRm4ONgkwnp6YopasljYBMIyS5mbXXrbz00Ko88KRCRR2kn7BGCMW5gAN6JNJbuqWJuKziGET5JpLAouuKjrTbsLSaaPFaJ9D/D4alAI29s7quaj0usAlo8RJ60j29Y0QGtGdsCxSL3T9LVuxI9HP8Gr9XQy+UBfNa3plm3hjQhv5iSUXYBfQQe1y8TKRPdH++PSpIsHNNkeHltvHdM5bQ3iZL5SFQcZzkjrYnw4lO5G4vGkXUFuy97Es346QISPleR5IjOr3+23SuIkMID5KfBdvxgGp10xEjESHb5vw0E+oxK7azbLsVkMaYiGYi9URyqllxbymCD2IoS2qxTADZsGgWaa1bXp9tp9dPZU+YZJpZteYIoD7k+zvO/wxM250A4A4f+668MEPqFy7eqyDGGawbc6CAGV4D6F2bD0S5zVICcdqQnkWyD5wh3IOuTCJ+bLMDbUQW+Ba9+nKSrHLKbBDOWDlqPBjtmU1NPZVlTPSUfcoE1u2xgqdT7+Nn49M8O+7Hof4QED87GdOz31s69Xbw+LvTag2WmaBR0v+Ru3vmm/GwkLT15wJl4fC5I7CYb8EIKUhUnDwXM+eeiJlFNAeaQZNZyuRd5NStZ4E+kz0VfYrknVg8B+bl2OwKSafYY/VY4k89Spxe0x7kliGxPMO4OIy4xO02n9hOudA8QnYb9ZjIBmoqKj53O8m1MgduxGNMZbaDApu2HmcaR0tg4
 +YXmsQr7
 S9PjKsnmJ9/uEMEWSMeI8RClmv9Qqw1nyeB6RgS7jpzlC9a5Ub/daQ3t0DnvHnwsH6BAZALilIlS1ZZRvzXD5fSKCa9L/YwwlYaDHXdMkBYIDSLjSe12g3iBjtHTvsEb9FviX5SlRZC0f54zGn5SRBg+oCss9jLchVrcaJfyAFcm+cjA92P2wSjUa73hUlU9MWxtQrlkRC6gezc3LX5iO7HuUTXc5G1uSk9Pi5oDBbNbxEbvDX72UPjCc0RgoJT1LOuOldNZOUupPL8loStms+KeQCsuwqfHA8UiPl+V+X26kfjSx/6fWe47z37xno3lOua/oV1h1E7+6UZ1aVJcgkNb8PHhNnwj2OVdlQh14fVl+N8BYS4YWbIde8qgZWYiHNlnCpsekrRDX7m4xP8NgfuTrxQOersLg+jKX0M4bABjBwg/F+oJA0muqmkRrv/QlXLRaHHA2fx3DinC2RFM/VfvGEE3wvx2cwLus1fkBJf+Q4lEGJFry0iIBqQq4P+N4/eqE9Gm0RHEb/1Sa9/glloC+q2MbayuTa5Esk0GscHpF8AxjP9g5zZJ489yl6rTK9tbIbQb+Rudeyl91WtkIgtYSGS1uizkPMUsfMT5zBJP2ek7gnAcVz9/bTp1Ealie37qd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 14:51, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
>> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
>> that a later write still faults.
>>
>> A read-only long-term pin can trigger an unshare fault on a huge zero
>> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
>> replacement THP dirty, makes it writable if the VMA allows writes, and
>> drops any UFFD write protection.
>>
>> Consequently, a later write no longer faults, which, for example,
>> bypasses UFFD write protection.
>>
>> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
>> caller splits the PMD. The PTE fault path already handles unsharing
>> while keeping the mapping read-only and preserving UFFD write protection
>> and soft-dirty state.
>>
>> This has low urgency, as it requires a read-only long-term pin of a huge
>> zero PMD. No need to CC stable.
>>
>> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I continue to think UFFD is the un-gift that keeps on un-giving :[


You're not alone brother ... :)


-- 
Cheers,

David

