Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBBF0606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNWGrkTe
Received: by kanga.kvack.org (Postfix)
	id E6ABD6B00EF; Sat,  5 Dec 2026 11:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1BBB6B05B1; Sat,  5 Dec 2026 11:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0A986B05B2; Sat,  5 Dec 2026 11:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5E0B16B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:27:12 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DC079A06B0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:27:11 +0000 (UTC)
X-FDA: 85510459062.25.526E7C6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 24E2FC0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:27:10 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NNWGrkTe;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796488030;
	b=XMQbEB5PCCjKzot23OwYL0N75bFZPJsLKM63LxpFEiAAOr1gYXXZATqJZgFp9mQFFJWJb4
	+raYi/BxE2GIfptVCvgGwJ2++q89fyCe6YgPxGth0INvN/Lp5bIh7BFHzVtLwkfJU0KDdw
	xwKItAdUgfZ2T5zmXyas0oRiDZE8Fak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796488030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=POVtCLTnmaz84f4P8csAhSNh7jRcBl2fMD1cvLf2NLU=;
	b=zDmxSYf29AW+kDUkRpDSA043U7MMoVhq/krfQIdTRPseg8FopbiPm/hO+cjiFVfdsB278f
	aUl3CeEsVOwUNW15bLeqTVUD7nouP1QB6s38y6h9Pkoyp61tpQFL6W9UwT5F5vLQ2qOi68
	svNzNUW8hjdjMQe4qrq5odoHCH8qAVg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NNWGrkTe;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1698600D6;
	Sat,  5 Dec 2026 16:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8CFC1F0092B;
	Sat,  5 Dec 2026 16:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796488029;
	bh=POVtCLTnmaz84f4P8csAhSNh7jRcBl2fMD1cvLf2NLU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NNWGrkTeWUPm+jeweMFtGNqxAvWQa9+/hRqw5nYctc4+FiejqLr0jNXqgYSK/H1G+
	 oqDhUzrY+fwB829ynH61EjlyQHNpFmZJIdcM9bAAM6E/wrZXZ7UaHOvM6+UV9fn+s8
	 GbA7YpLSbTfhL8PenSTDnysJ/CJctDdLUkjHEojEBzqUt0uJErFBL2lm+h+lFgwJJZ
	 9tp4SAfdmN0cCOmdcmQjglRWnQvtVcGQuU1Odw4hwemEYWKdhvSyhAsVwPa9ONcUxK
	 IsQacBM1xDq9ERAAyoSEx7khA4f4usivjzeXqEuK/av6qXT5nYG/WVMwIyuTxPA2ot
	 AIx/M01tqGzXQ==
Message-ID: <2ebd863b-81f3-4ef2-80b6-02fed5e6f03a@kernel.org>
Date: Sat, 5 Dec 2026 17:26:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 23/31] mm/mempolicy: check access under
 exec_update_lock
To: Oleg Nesterov <oleg@redhat.com>, sashiko-bot@kernel.org,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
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
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@hansenpartnership.com>,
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
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
 <sashiko-outbox-251536@kernel.org> <axQQ0c2_O6IfIMKI@redhat.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axQQ0c2_O6IfIMKI@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: muo6uyha6h38wawfy8bixwss59e9qua1
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 24E2FC0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796488030-651668
X-HE-Meta: U2FsdGVkX1/Yml6+P/cf2jAMisNQgkNpmypIAm8G4W7DiTzgMuQEi3mUI5L6k2MbB40Ph55sQWh5NCc3992dNbAvspuCqmVQTMtmgFDloSjCknMpltFi13m5ml8yUxk773jgemnE2rrjFOi2P9zn5pVIkAunOpLpbD9tSc8whTElhKkIABR3zyUCZkF4lkY//BobOYKgPgshhcouygj65hVTK4MhtB37phaHzb8F5OaOLGGyOogEF/H7Dmmlix2uuOwTuhNpkuMiaPcrDll7sohpux1xFGpmNuUcYXKQ7LqkabLwAVcXikoDJINyrEFjnMnCh4BGqZ0RGfTycuJPwXY1n5ahA+pXDgB6dRXu7+CimPgiLSy392TLhy/GfGr9vdRsLp8LXfYSzJMNObLUAQ3JEujIc6fK1R5tz8GCTmxxxKt28RI2Dp053Fn6BSNV515AAZ7Ma2XMV6V4hgpzCSOt3s11u3iFfsEHSPmEOQnCSgt4ESOfIKkVI8OVcRQw08Urc7hgWrp/FHiYs6BilvDloU28e7IaGWi2lXcQ1wxAXa1x9NlgHOiUANBCiQYQTGxd3RKLUdvmfFyxic0q7tiEmVxP5DVFvyKOV9dE/ENtIy/YY4AVRN3bb+tCz6SHWD0pPh+2ZpOCBnKlq5dHdjXHkUjzw1ju9+MnyLJkulQd2dY5BOW4KSu7XbZmdcN3Z3MPlh8Lu2vRxzdziTsDglAmL+CEAHmrWUIxi0fh/nURazAU0qjmB/Luvh5hkGhl4vjVYhvJ9gjN+6SyLKUWTnzWbE1mrG7OK38obVU2ulzjHpid+2w1Z1Am3tIztmLMd0Cuq81sjjzEqSawnnlYpy19FrxPChIPZxm5nUMsMjGWcOWPntqgI8MS1sJ0lNhE0vhax5sqfL/pV18s8Puhpm4/pcN1XwazWQbp4ZUMCiNkQKaMGLWyIJVSLzQUM/53SgzOAPy84+l3f3Txkbr
 kas+XXhw
 J18btSjcu507W1b0RRmP4HhiewD73zas+daMFKJoscW5g9slkngIuO6kAomOuzOP0XOqOeCn+6gmBx5ITu6lBQILdKUjiSbIKbqiuRIaEhjL3CyF6ZaQNOnxMV75QHSkFt3/H3pxGLrYd039yVOCqUvbexLt47v6g8b45Ns4/RfoHzv2NRyW9boromRa73g2EPGPg1qWuSlNfVM+cAUGb5hYJrlsO4KrsBNkFlK9H5x2G2t6PSdvK6Zo/aUExocgatlnxPIqAggnXgkdLkteLTX4vLirXB5MlPzYauIWPp8o3zoEruqzTDVtBucQsfVNKaIn0tpd8sc2rj2xfHAiQQxvkrqO6d93eAFFO/d5FyJQ+Y0ZHwFwKAz9cMlh+z5cFltnlWcA1xkJCOBThaTXicUezLfVInX8AgVRIbeKm1qwPlvEN3C43SqKql3RSYxG4ZnYRt40ExqGZWE6N4+kVgzBhXFEs9OX/hWXMQeloOfYSvbm7RgSfHvr0H3xO0P/Tm8hFAxZrq7Pj4dbjrdc6scNUFdJRI6KLAR+12Dj6MazOdANcM+o4nWJAhzSIlyVS4NigTT7IJXofruU1q+3CElztmDBiGuAKkLJafo/a5jjyfvbtIp0KPZoHsdyrB3hjbBtnAn9Yy3Iic+MwCk6VFT1ObQmH1PcBLK1Zn7/kOqG/PJMa4al/KOh+uqzgEfog/5+ypdfW6DjKqqk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 14:25, Oleg Nesterov wrote:
> On 12/05, sashiko-bot@kernel.org wrote:
>>
>>> --- a/mm/mempolicy.c
>>> +++ b/mm/mempolicy.c
>>> @@ -1981,6 +1981,12 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
>>>  		goto out;
>>>  	}
>>>  	get_task_struct(task);
>>> +	rcu_read_unlock();
>>> +
>>> +	/* Exclude execve() until we have grabbed the MM from this task. */
>>> +	err = down_read_killable(&task->signal->exec_update_lock);
>>> +	if (err)
>>> +		goto out_put;
>>
>> [Severity: High]
>> Can taking task->signal->exec_update_lock unconditionally here deadlock with
>> Landlock thread synchronization when migrating the calling process or a
>> sibling thread?
> 
> Another reason to avoid exec_update_lock in landlock_restrict_sibling_threads().
> 
> Mickaël is working on the patch:
> 
> 	[PATCH v3] landlock: Do not hold exec_update_lock across the TSYNC wait
> 	https://lore.kernel.org/all/20261204111754.1452982-1-mic@digikod.net/

Okay, thanks, so I'll ignore this report.

-- 
Cheers,

David

