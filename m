Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE446606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkLQ6osf
Received: by kanga.kvack.org (Postfix)
	id F064A6B05B0; Tue,  8 Dec 2026 07:11:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDDA96B05B7; Tue,  8 Dec 2026 07:11:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF3926B05B8; Tue,  8 Dec 2026 07:11:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 74F286B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:11:31 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0D02DC0C0C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:11:31 +0000 (UTC)
X-FDA: 85520701182.08.F3FA8CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 440A91C0007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:11:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PkLQ6osf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796731889;
	b=cvwGrRctFqLpn/j9SXufMelXsgkXRny6hcYIBG4OaRbh60HW13yz+nc4l2X831Zgo1/5+l
	cJ9rGGBYJTAF0hMLJCRcwjTuqF/JyZTkjIEkjnlP7bZukzFitLu7l0Et4wHsk85BJ9zma8
	NvxUYEvkzTEkJrNmFdNckDYA88DIVTg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796731889;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X15OHh623ACIvG4tq4IZc1Ro2ki3qNHa/4jYuHzSpG0=;
	b=ULY17qUkyk32A0qmElHFPawKLiWebhzBJeu9SxBhm6JtxPzqcpBTxipSJWgx/uxPCSomHR
	Q/zOJP7c1X969WEwiT8Yplj8PCauF9rk97jOndE4Rbc0syLAkR/NBD4RUKYObUayU3XgFp
	KQoUJavoCUI+MqGo3GuyOzmPp+4Xp3s=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PkLQ6osf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B99A42377;
	Tue,  8 Dec 2026 12:11:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821961F00936;
	Tue,  8 Dec 2026 12:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731888;
	bh=X15OHh623ACIvG4tq4IZc1Ro2ki3qNHa/4jYuHzSpG0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PkLQ6osfIT7scdoQ1+Ju9vNlHVaJVjyepDsDsesA14DPK7/eHIgGD4WenQkxpzmV4
	 aC+QoRfL7JofrDw3WFsQ7yPZ1GJgi2uyE4aQCwooJx6clz2ilGxZfHJ1hNDKYRmD8h
	 fuDnrhxYpHTw4q8woDKk1ZCkczJkSH6cNS1LtC6VxU8v5BuBupfEi6rXsF55xaLX3r
	 sJbCJVfptVKnL3AmYJjX8j6ZJnm1DAVah9DeUZ5kyQBz6/FZmMdMFzmsWPRexNVk+T
	 pMwsaIZ2h9Rh/F5faDAe/FhBE1BddMWYYAOjxRALgjkSVK9vdXVPFZajBp+0HPtGTL
	 q/7Is2sPiSC5g==
Message-ID: <a8b200e8-f387-4980-bf09-f1e977029fc5@kernel.org>
Date: Tue, 8 Dec 2026 13:11:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Content-Language: en-US
To: Harry Yoo <harry@kernel.org>, Roman Gushchin <roman@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com> <axfoBFCJ4CNhkxSP@thinkstation>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <axfoBFCJ4CNhkxSP@thinkstation>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: bsbtxukb6ctd6scmjzntt38q5cgcirgk
X-Rspamd-Queue-Id: 440A91C0007
X-HE-Tag: 1796731889-645768
X-HE-Meta: U2FsdGVkX19pwwscuBUElZ5SjGUGgAhnN3BTPepL53BBtIxGGyee0IsyY4hZZmzJWaiD9JXpELic8qAFIra4oYRKMSDaGmHtJk8qFl5xt1+aa7Avbbn2DUKEW4JxyJOo/r0NMbDUDCc3p27uWg1vSAoNUQb9LxQYixtXEuZqMS/SmPOqBTqbg6kP2gshbXtaeDknXuP4pv9TmKMvtmM9rsfWth7JxSOOJFBoyKmmjBYDYzVwWyvYwZdKRBy/FIAdRH+R5amJRwrPcXlmRfG894DdCkFrBMVKsG+8hsZ7Ty/f65ETMKwlr5+LcWoq9CE5EJrXHRfNKRMo7c2DsA00hfnyvz2v+pkq/dhMdLn4lE1S4PojrX8BYvVr89mLW5kub0xBkpMT/0v+wCRrPFA7haXz4f8XVywW3Toxd5DZ1JpGpuAW+72ipfWTpTPuvM3SJ1tyDbXKXOZgfTfYLJuhotIt7y/mDAsBnSavSZ1MrfG+5IHucAZDnbBrn2oDjiylNxs0Uz5O2yykn5rI4MpiPpF791vwVAymAB5cKKPdYITjUn4bmt50xx52uiYxw6xBncqTZioZ1zzfJac0gIrfj5i+HytvJ/wfn8Org621p7+DStYsrwplAvV3b9iR0Ka8b197Qn5MvGS29fu14YA2TtaTPpnybvUIJHJ034PFPz5GFBJHt//kxnTM6VoBtUg+z8k6ClsW3AmdyXaz1RxhGHHl5XId88SgyHYzMvKxH+H8mcPUrXBclwm+4/qp/YoyFSkCBdUmimJrHOCY4jVwT2XV5ARf7rDkrEcOjgAkEPN3i2+iPX87MzwsQgWLcTYOzubxVAsTyrfSYZOdNWJQicONhSn7AQwpMSrvI6Kfty0EW9NRwNMTt2LrQf1ha2ZLFSlv80c/mYKlhPr6o6AfpuLWdmwCGQE7TP9NQGuAWi47wOJB230ydxyxmqltY4QbqrwguBk8AePqae4EMLA
 BRtBDTC+
 fKtIzKLct/n79UJpxY/nNM1QYqCGyZUpDixhhMNbr1ZWxCyBlvKNPr87+K6cTbwvYJHnJJcfjXJKTth/Q9p4vCoYKUsCbaj1Y9YnpIqISTn4ToOXdm6dvmJz7rJoWNLJvNdLHhnlX/AwzeG+QiKqr8MSKP54AuNbnb4ZztRX2CuM75Tw2ZU0S0kP2s5jlp6pbWUWY9I0YvoTcu4Z5BmzqDQMqNtTMK1S9/53RxWFpXwuyPvf+7talmJmuMFzzvPoNRncsLWmiLV20Xpl7tzTFWbheDuCOyXmStEagMhVXSLEEVoukxtvMY/f+1vfrh3++1pW3EYiDKtj0RSX/lJOd9kkGdtddEwaNWrVIQwXcuXP06ybyAkmYckLtY7SwPgaN1ROvqJtl4t/cLVutbXvi08FvzdVjIo9fLLj2dbsxaPM1kuyYmCCQcf/ZgqqScjIr7nLbXnpaF/SCSCJtGK51XvI3Jsm6X2wNIZ1LNL34ESE6qq5bCBow8iXDHoHmECwDbMFd0jQtmXltIxKvBGiabjIP77KOUBB21FFRqvvC/g479rcMyA63N42a2P2Jk9hy2bpen59uTV2rcXQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 12:29, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 08:46:11PM +0000, Roman Gushchin wrote:
>> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>> 
>> > On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
>> >> Please drop this patch as Roman will continue to help in maintaining memcg.
>> >
>> > Hi Shakeel, sorry for taking so long to get back to you on this.
>> >
>> > As per other responses, this is really only about bandwidth.
>> >
>> > 16 responses over the year and 4 over the past 6 months, for a component
>> > this busy, suggests the bandwidth isn't there at the moment.
>> >
>> > As David said ([0]) there's no shame whatsoever in this, we're just trying
>> > to ensure MAINTAINERS reflects those with the time available to do the
>> > work:
>> >
>> > 	"A maintainer that is unable to keep up with the responsibilities, for whatever
>> > 	reason, is in fact no longer maintaining that code.
>> >
>> > 	...
>> >
>> > 	It happens to the best of us and there is nothing shameful about that.
>> >
>> > 	But that person will be listed in the file and contributors will have the
>> > 	expectation that people listed as M will actually take ownership of their entry
>> > 	for code submissions, reported fixes, high level guidance, conflict resolution,
>> > 	community work ...
>> >
>> > 	This gets even more important as we delegate more responsibility to MM component
>> > 	maintainers."
>> >
>> > So I think it's a question of whether this is likely to change - Roman, do
>> > you expect to have more bandwidth for memcg maintainership moving forwards?
>> > If not, would an R: entry be a better reflection of things?
>> 
>> I hope so, but obviously it's hard to predict anything now. This year
>> was really busy with Sashiko. So if you/David feel strongly about it,
>> feel free to drop me. R makes not much sense to me.
> 
> I'd vote for keeping Roman Gushchin as M: in MEMCG for now.

Well, it's not a vote. Real stats are superior IMHO.

> He's been involved in memcg consistently for years albeit with less
> capacity recently to raise Sashiko.
> 
> I also recall when we discussed the dying cgroup problem at LPC last
> year Roman got actively involved in the discussion and provided
> valuable insights.
> 
> We could revisit this and drop him when he actually disappears.

With tooling like korgalore it's easy to get filtered patches for the
subsystem and review once there's the time budget. Then we can revisit later
and add him back.

> (I've seen a couple of maintainers completely disappear in slab, but
>  Roman is nowhere close to that :D maybe I have high tolerance for
>  this as I work on slab, dunno)

:) true but I also see it as "let's not repeat that mistake again"

>> Thanks
> 


