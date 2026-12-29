Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC08F606A684
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Hr8MPBV1
Received: by kanga.kvack.org (Postfix)
	id 0EC4F6B00EF; Tue, 29 Dec 2026 01:25:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 085316B05B2; Tue, 29 Dec 2026 01:25:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDD176B05B3; Tue, 29 Dec 2026 01:25:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C544F6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:25:12 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 46DD616086A
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:25:12 +0000 (UTC)
X-FDA: 85596033264.23.595E1F2
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf18.hostedemail.com (Postfix) with ESMTP id 69C6D1C0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:25:08 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Hr8MPBV1;
	spf=pass (imf18.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798525509;
	b=qasJSoKgKTDScX4Gd7gg7u7/kK14XX4VLk12DH8ENZM1MtMT1ilFflB8yLeRDmbL8wooh2
	lPxLWOmglu6xUSS98XniUzWD1VPbgA5xpX/0HyqqMbkvWud/oDecXduQYeM0bFQrWL5iLe
	CB9P1v4q6O24iVeBu6kLrlyjMeR0ykk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798525509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UUI9qTxXyw6s3RChh9saZVyjZcNjiv9tyA46b9hmvCs=;
	b=0mLIu4YlPtGhdmYycAu2LLY93CLuzUNC/zqpJKme5vXWkD/f5jYtwIUryjNpiXGnzSq7Rv
	Ezfs+HrZlSE73zswPqNsEkzAUcN2S18O+/vRaHmjwMQO0PUKhKeAKBZ6gsHdl9tloWBM7b
	GIfH1O/nSTC9xBX+XwaCPaBdVy1IszU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Hr8MPBV1;
	spf=pass (imf18.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=UUI9qTxXyw6s3RChh9saZVyjZcNjiv9tyA46b9hmvCs=;
	b=Hr8MPBV1h06/Ss9+bvmgQp89cbCYykdl47ZQmm9ulaCnqhXHS63/0eOJwZKmdBJkyiiab9/0B
	B+4RmTsT8rj/KvdVILinNo5eTq3j+dYZUwhBN26MSWrkroj+UWrfzsreUi728JYUZJHTY7+V2W6
	jy36blCwUtYR/X9Vxqr9DfM=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jz36L0tBNzcZyH;
	Tue, 29 Dec 2026 14:22:50 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 32EA040561;
	Tue, 29 Dec 2026 14:24:58 +0800 (CST)
Received: from [10.67.110.140] (10.67.110.140) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:24:57 +0800
Message-ID: <ccb0f634-2a29-42ff-b5c3-5a892c3e86ec@huawei.com>
Date: Tue, 29 Dec 2026 14:24:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 -next] mm: zswap: stop shrinking other nodes on
 LRU_STOP
To: Yosry Ahmed <yosry@kernel.org>
CC: <hannes@cmpxchg.org>, <nphamcs@gmail.com>, <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>, <lujialin4@huawei.com>
References: <20261226021001.3034727-1-caixinchen1@huawei.com>
 <CAO9r8zPn+0FQHPi=judQ-gLWhfn3=mr8VLb+gr5VVn3P0FDdnw@mail.gmail.com>
Content-Language: en-US
From: Cai Xinchen <caixinchen1@huawei.com>
In-Reply-To: <CAO9r8zPn+0FQHPi=judQ-gLWhfn3=mr8VLb+gr5VVn3P0FDdnw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100010.china.huawei.com (7.152.184.41)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 69C6D1C0005
X-Stat-Signature: ybngprasy11f8pojjkibpobpdwibqgh4
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798525508-219941
X-HE-Meta: U2FsdGVkX1+gi6G/un30WQNGV0j5X7OTT6BbEu8Qw+Fh4KWImeODVIDlFchbND+MnUYYwSBesUs8kJf3uIK/P3WNWQOmT1t4ahBM5UNDEq20R+j4Q1ESgtNg2s5vFsk41MljJRYGAuR/UZX83LUrc7ij1uCs5nLtKQSGJwSiIIJl3ikATRdWj5KOsJf4k5Dt1M2gu47Ka0bsG2qn6+zAtx0hG98ibAc33rmkfkXZhUw57PCKhGtIIzsuwKf49Q+1OOzerAQrEU3kQt8oviEN+c3xrbORkSwmkXog2UVpZa0oRY7t+8o1FTP6/niDgdOabVtaHJwkurG7b9ReM3g8lOHNTUOWNRfJS+K/WBuWc+Sanfcj3BEQmkrzh0p0BGPo/jdW1ym+gNlKisFH49vzmTMTM/WRGjNzASSCwm+SVEPuUSLuMp/TrKnTPAJ6inZgsrY+pEkQ8cgt7FqgjBjT3eR5XjbhFUAKF9kgYfz6LNdWB4y+tTu8A8vV5StuDzuoJeBX4gFp3SBQCyWEtn8mTYHWenSOVr2gx6hzRAv8oq8SrkwexjmioHruWuStQGPdwrrkNOHao9CmdQLDqDOsMM/uJJq7kOj9FtAw2SADQqIGHv7VZlJ6P+BJKcENJ5/rToGYMfaaU9vZfn7qy8TRSSYVr7VXdKaDkqenXJ9mVYsBvsyjHbMwFch9R18v1S+qNxzEPM8/RmrrTzJ1DSwfaZb1LsBDH0mEbDc4pS/Ce6K6AgbUo8RfoTSuE/sll9l0jGN8NcAJPdmiVx5Y2PfzRcP7VSyW93TMkasaAnPlp+KKnGnA6fv0m6PQnK5jQLNpBW9aE7xWMq/bw+psbfeVhSAZ9aPQAQfME+KCMymhe6JAXlECarZBP7DGnciC50+Q9Iz8aV4n+Wk5QeFz++wITHdz7pd5AToe5SkSwAs9vObMxXnAaCHTJBHCilb7pjuB1y3rugmFZwMMFNieuQy
 9dCxQlp7
 bDfO6lgK+NkwgG7b4CVwgzX6octpOiEJsOaxDrz1o57CojN7xcQFiLNgvNt2JvWFmqseSZQBntSFYcigFz9OrM7FKtAkWFzbE6pSKYEPgV9hJ697G79Ruv8U2xKGRwWHPr4Fh8ZAy0l/NaidoXZGicOgRvpeeWlCi+/u3EKAiSYR7ZVA6SPdOr9vycU2QaqcW4+GRTOxMLkOAuhkhpn+94AoQcU6bpT4a2rJiPdRqi7OJWOgkQydPyGUu82vebrHqpXMKm1VlRoQakCI+eLzgGow5ajR4Z9UcfFV+StQEE5dICCezPlGZl5j3Ptg+zNAkQGbbwLFlx4XmwfF+d0EGD6ClAJQfAtfAL5DPzkb4NjAyoKDoBAqUq8qn/yM4wVVNmVPRpV/LBKA1MYxb6wzZa95o2nGkRkbvLlQNl6x/Xriw11IT9s8O8FwdPaPKrjA8/2FNTK8vCIkqcmxVspRQsmW+XxJZlAWs9hDC87jG4Rj4h2QCqDtUvmhNRZDNBUkBVBnmVVh6GVhrPNaB84dny00GhT76Cs/4TPy2wlEPsD0cZrrznA1H39keig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

Thanks for the review and the detailed suggestion. I will split into two 
patches
one for refactoring-only patch and another add break out in shrink_memcg.

Thanks,
Cai Xinchne

On 12/29/2026 2:19 AM, Yosry Ahmed wrote:
> On Fri, Dec 25, 2026 at 5:40 PM Cai Xinchen <caixinchen1@huawei.com> wrote:
>> shrink_memcg() walks every N_NORMAL_MEMORY node with
>> list_lru_walk_one().  When zswap_writeback_entry() fails with -ENOMEM,
>> for example because the memcg is at its memory.max limit,
>> shrink_memcg_cb() returns LRU_STOP, but this only ends the walk of the
>> current node.  The outer loop still proceeds to the remaining nodes and
>> starts a fresh walk for the same memcg.
>>
>> Record the stop in zswap_shrink_ctl and break out of the node loop once
>> the current walk stops.
>>
>> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
>> ---
>>   mm/zswap.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/mm/zswap.c b/mm/zswap.c
>> index cbaf928f869a..76476601a3d6 100644
>> --- a/mm/zswap.c
>> +++ b/mm/zswap.c
>> @@ -1057,6 +1057,11 @@ struct zswap_shrink_ctl {
>>           * the swap cache, and set it to true.
>>           */
>>          bool *encountered_page_in_swapcache;
>> +       /*
>> +        * Set when shrink_memcg_cb() returns LRU_STOP due to -ENOMEM so
>> +        * callers walking multiple nodes can stop as well.
>> +        */
>> +       bool stopped;
> Given that we don't set this to true every time we return LRU_STOP, I
> would rather name this something like stop_walk? I also wonder if we
> should also check this in zswap_shrinker_scan() and return SHRINK_STOP
> (similar to encountered_page_in_swapcache).
>
> An alternative would be to keep track of the error here directly
> instead of 'stopped', and always set it when returning LRU_STOP, then
> have the callers check that. So zswap_shrinker_scan() just checks for
> any error code, while shrink_memcg() checks for -ENOMEM. The advantage
> here is that we can replace ctl.encountered_page_in_swapcache with an
> input-only flag (e.g. ctl.stop_on_swapcache), since the output part
> would be covered by the errno.
>
> Basically something like this, we can even split it to a
> refactoring-only patch converting encountered_page_in_swapcache to
> input/output fields, then the added change to shrink_memcg on top,
> WDYT?
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 556953a63daab..06cd651d867d9 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1034,11 +1034,12 @@ struct zswap_shrink_ctl {
>           * once it is done.
>           */
>          struct swap_io_ctx io_ctx;
> -       /*
> -        * If not NULL, stop the walk when writeback finds a folio already in
> -        * the swap cache, and set it to true.
> -        */
> -       bool *encountered_page_in_swapcache;
> +
> +       /* Stop the walk when writeback finds a folio already in the
> swap cache */
> +       bool stop_on_swapcache;
> +
> +       /* The writeback error code leading to LRU walk stop (or 0 otherwise) */
> +       int stop_writeback_err;
>   };
>
>   /*
> @@ -1251,11 +1252,10 @@ static enum lru_status shrink_memcg_cb(struct
> list_head *item, struct list_lru_o
>                   * Also stop hammering if the allocation is failing (e.g. hit
>                   * memcg limit).
>                   */
> -               if (writeback_result == -EEXIST &&
> ctl->encountered_page_in_swapcache) {
> -                       ret = LRU_STOP;
> -                       *ctl->encountered_page_in_swapcache = true;
> -               } else if (writeback_result == -ENOMEM) {
> +               if (writeback_result == -ENOMEM ||
> +                   (writeback_result == -EEXIST && ctl->stop_on_swapcache)) {
>                          ret = LRU_STOP;
> +                       ctl->stop_writeback_err = writeback_result;
>                  }
>          } else {
>                  zswap_written_back_pages++;
> @@ -1267,9 +1267,8 @@ static enum lru_status shrink_memcg_cb(struct
> list_head *item, struct list_lru_o
>   static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
>                  struct shrink_control *sc)
>   {
> -       bool encountered_page_in_swapcache = false;
>          struct zswap_shrink_ctl ctl = {
> -               .encountered_page_in_swapcache = &encountered_page_in_swapcache,
> +               .stop_on_swapcache = true,
>          };
>          unsigned long shrink_ret;
>          struct blk_plug plug;
> @@ -1287,7 +1286,7 @@ static unsigned long zswap_shrinker_scan(struct
> shrinker *shrinker,
>          swap_write_submit(&ctl.io_ctx);
>          blk_finish_plug(&plug);
>
> -       if (encountered_page_in_swapcache)
> +       if (ctl.stop_writeback_err)
>                  return SHRINK_STOP;
>
>          return shrink_ret ? shrink_ret : SHRINK_STOP;
> @@ -1412,6 +1411,9 @@ static int shrink_memcg(struct mem_cgroup *memcg)
>                  shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
>                                              &shrink_memcg_cb, &ctl,
> &nr_to_walk);
>                  scanned += SWAP_CLUSTER_MAX - nr_to_walk;
> +
> +               if (ctl.stop_writeback_err == -ENOMEM)
> +                       break;
>          }
>
>          swap_write_submit(&ctl.io_ctx);

