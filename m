Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7815F606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqVQTvZ1
Received: by kanga.kvack.org (Postfix)
	id 8EA636B05B4; Tue,  1 Dec 2026 11:23:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 873B56B05D0; Tue,  1 Dec 2026 11:23:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7632D6B0609; Tue,  1 Dec 2026 11:23:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 118B36B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:23:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 96A73405C8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:23:46 +0000 (UTC)
X-FDA: 85495935252.01.A16E559
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id AC69780002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:23:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FqVQTvZ1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142224;
	b=kFBlkq0lCR+w4XA1HIxPo5Hns2PhegLEZMq0jXgIjH8Tgu+HJgZ3Kjtgyb4lSBWTdSZU7h
	7H7un2CqkbZ75vsmUNgNscdVcPzKhN1Yl9zU6vuF9pKns/3AWEvB3kfwaNDb11BlEuUmcr
	R/ao2d6EkSlS/O3cI33qJ5jmOr88GA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142224;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j/AR4H/HkXreVN0CSTe42CFCVBL8hIrUVgF3/4n1kAk=;
	b=HYh2PS+fsfSa12in8k0Fr/f5EtTS5axdfwo1I1bM0ZjejA/laFBgE7oU5CaedDZg68aFxw
	pVSn+4UxjtQ638zEDYBicTJx98JjGDf6xadqtu/GFbS5dRpKRsOv1B5dSgIrFhiNxDB7r7
	/V9aUtVlmnEQVFwx+CC95wvaAJyeiUI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FqVQTvZ1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D31E7430E2;
	Tue,  1 Dec 2026 16:23:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7171F00893;
	Tue,  1 Dec 2026 16:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142223;
	bh=j/AR4H/HkXreVN0CSTe42CFCVBL8hIrUVgF3/4n1kAk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FqVQTvZ1STLkaKWO9DUE6E1LR1n6wOsIxEwopxQn8y+JjhENjm0vOLilcv7pJwaLG
	 KIpNrB719PqJi7weA3a7/sYNVcgm+ICERgGDIIaaBLQhhe930DRKpOnjh8emeXNgRG
	 Mru5kP59pouHKiIcwSWuOetv7tUZjDBiRMQbDliyAAVcyuqwTbSEeuhZFQo5c2vK4D
	 6zgYSaDzm/I+qrt16rEP/jtO0gc065uT06Wy4WdB1ewom6LDY3EJQQj51rikerVLb0
	 lO/WHJoORsi3OehRy3LApy/CCvOtFcQYqmc+dhb1wTtr+apaVKDJd6NN/nCDjckxjH
	 mH84df6IMP0Qw==
Message-ID: <900ebf23-8f3f-4ed3-a125-df047010cd31@kernel.org>
Date: Tue, 1 Dec 2026 17:23:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without
 FOLL_FORCE
To: xu.xin@linux.dev, ndokutovich@gmail.com
Cc: akpm@linux-foundation.org, liam@infradead.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, mhocko@suse.com, rppt@kernel.org, shuah@kernel.org,
 vbabka@kernel.org
References: <20261130173950.41003-4-ndokutovich@gmail.com>
 <20261201071530.523346-1-xu.xin@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201071530.523346-1-xu.xin@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6ne1nog53dx3m4ahw5iey6b5xq7aira8
X-Rspamd-Queue-Id: AC69780002
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796142224-283056
X-HE-Meta: U2FsdGVkX19sOg1iUDhLsMbRIPB2th6p+uf7m1uiK/BDNeKViIYOkRg/HbRfaVGc/Km6xxz1vExy8Htn4gTWZ/84DAeoXL3x1xE+vwpbBrIE39/K6B+95rVXugQgSxiBlH82WLQx/GL9KEiVtxYtFh6irgf0ugTGt8ea/hzpJ+9d/RWS/KGPVM27nOHzn3mS0TPAVIrEPKAT0bDasAY65vI973AueuqTnsWbB6DDvTiMvHrAsOBTHb+3Hb4S47JzGAq8QZkvgElkfrCxr6jlLjWioJIqs81jNigmcqRGxJKu03UwfQGwdc/MDBSilL2lDmOLstj8SSadBvp7Dt8bK5+pakmVBvi5cGqTwrpBbUKYoJKStTY6HH4t8y0l7SU98MK3mTED4/Kcqr+IfVkZqt1JuL07b80NAGtcThczH1u3lXjCwaic5yB/dHIM+eZyth0kjldQtyEhlFfHvmgD5gwP8SDESP+7nE14W/zyu/pqT4gGWKjRIqchm9Mw5UHE2/8zsXqGV0BgAi4EBq+XX0uf7K9M+07dzcLO5JOFmD3PGomwt8TDU4ycD/An8pC/UCKOYjFIGgn0cEQaM5IBVYeoL3pC7s26QvnQ0JJQlFzuoj1OCNMNW1kNazBn+cDqqKm9dWUke+mzp0uNaTk1d8tyFIvPZSIQBQNqn0+uFNZ6gHVxoEzHkmJI4Omu/i7zO9ADG6A6Em8OVJzg0jQ21awkf2JKrmM7PJAuNTfS1ZL98on+EUNs9CQS+uKG8tFIXL6lAQ1TOnL5cquWF1Y2bWVZEc/R0cLhEsYX2L8tqRC5/mtxNyyl9Kk0xU6WD6+bhPi5NxYqSp2Dysd4Fj0Ia0lJEIAbMZpUx1THZSgxXoOjnbN2QipYdketwJ6q6BYwx5vxc1Ihs4ypD7Is+5dj9jD+S0g47XIsrJce9K3W0PpWRIRfxpy/Zxpri6wxzSTSrlUZW3u1znuP1R+IDUY
 7y1IFqp4
 LrXi/YGKNn9OWBQtHdwD/hj9RiPJmlmvDBE/ibAKd7d674SbkZS/s/0r1hO2o/NZx2qdKQKAUxdoMCNUfc6fmQqvOUevrdWV2jKvUQBRBLSMpiSXmnLxiWRyT2ru+jL9AKyAm3eRAPTlHv3Ujh63BDqZLKOOBt7GdQSYY1NyTNSaQFIUYfAi751mQWQTiGZzJ7gZDYyJWhTzebWt0KVLuL/hbnlfaoj3n1fjNvztwvJQIt2nQuKuENdKUIM9ICPpZcZxjIETkjjyInQdXDvlb6mXV+kcpmvw2hHhs4C9Udqr47IGPf59unyT6XYYyjq4HfeXfeDeNrKwMhm59qSY8q/Kse+tIKwGCUKloQkurI3R+zNY11wixdmm+8OtzkSOq8cbL6vBIqLqwVddMUXp4j9ba75qSHKj0Z1dgwYP0S4HfFwacoVGhgHzrtLPs5TR07Q/bkWa+0e5skLuF9zSusEjR6p3OV8oXt5i+gO6JxY6GYNujnp6tq0bQSHCVQ7FNVX4L4zQRqUhRmt16K+4SDb5wR3bUquEvlRIiIPNrQzdPfH2xDwZw1vxqPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 08:15, xu.xin@linux.dev wrote:
>> test_prot_none() stores a unique value in every page of a PROT_NONE mapping
>> through /proc/self/mem, which is a forced write.  With the default
>> CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports
>>
>>     not ok 5 ptrace write failed
>>
>> instead of skipping.  Check the permission at the start of the test and
>> skip when it is denied.
>>
>> Commit a3907a3169d0 ("selftests/mm: specify requirement for
>> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
>> mm/config, which applies once that fragment is merged into the kernel
>> configuration; this skip additionally keeps an installed binary from
>> failing on a kernel that was not built that way.
>>
>> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
>> ---
>>  tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
>> index 31c06c72203f..ffb25b250d2f 100644
>> --- a/tools/testing/selftests/mm/ksm_functional_tests.c
>> +++ b/tools/testing/selftests/mm/ksm_functional_tests.c
>> @@ -629,6 +629,11 @@ static void test_prot_none(void)
>>  
>>  	ksft_print_msg("[RUN] %s\n", __func__);
>>  
>> +	if (!proc_mem_force_write_allowed()) {
>> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
>> +		return;
>> +	}
>> +
> 
> How about "FOLL_FORCE write denied (check CONFIG_PROC_MEM_ALWAYS_FORCE)" to give a clearer hint?

Yes, or something even shorter as I proposed in reply to #2. Thanks.

-- 
Cheers,

David

