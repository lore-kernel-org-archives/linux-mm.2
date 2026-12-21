Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88541606A339
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j6lI9qz3
Received: by kanga.kvack.org (Postfix)
	id 9BF536B05B0; Mon, 21 Dec 2026 06:36:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 970F16B05B1; Mon, 21 Dec 2026 06:36:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8863F6B05B2; Mon, 21 Dec 2026 06:36:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 216FF6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:36:36 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9B50B1A1421
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:36:35 +0000 (UTC)
X-FDA: 85567787550.15.4FE6056
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2F348C0018
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:36:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=j6lI9qz3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.174 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797852993;
	b=Lyui/3uiuljXwT0DvwMms3X4nvfSUFk5mcUFl2OjzDmMkPHyCOvx8Pvp6UI9irY24fVJ6Y
	7CcPVNRinoo/Tu4h42oRKUz0A2GvbBWyVousiEGJedCVNcyChz+Nwh7rho47EAAMN4Ww5L
	0Rnmw3VzluuOZ8IytbE8kiT5h/SWkto=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797852993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XVLrcNLjExsr3HqWh3tbeIg56RzU+Gytxr/BhEbqmkI=;
	b=LA1I30U+k4bZyKAMYJXH4uiyDBn81zjz5CEajOwsY0IXqYbiNIya9xWvEHFWVmD/erc2JZ
	6Dkv3rIDs3tGGXvPB5v4r6irJsiO7hwy/zqGccK9YcXalHJ16WpnGY7K3BdDJu7PXNxjpw
	iK4Acf02GPqEIjAAEiwUJT/wLFDawow=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=j6lI9qz3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.174 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Y8gxer7Uq9AFLgfv+TCuR8G2+XV+2lFGn9ZK7jgKiUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797852991; v=1; x=1798457791;
 b=j6lI9qz3sDb49vIPlsMOen14Nrg02vq/5P/ud1vHkiBiDpwikfl8f8o3HyBSdH0e1NW7lin+
 iAqv/btaVxDkfx3G9jBYLaHpD9oTmwqReHnisxiSVHBSDHARXyluEIn/d+gRzCdqdeVq+TRZqvR
 4MXQOjSTkE715S4+BGN1RR5Y=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a325526568166f92;
	Mon, 21 Dec 2026 11:36:31 +0000
X-Mizu-Trace-ID: a325526568166f92
X-Migadu-Flow: FLOW_OUT
Message-ID: <59a3a04d-5f4e-4a12-81a7-37f57dbbef09@linux.dev>
Date: Mon, 21 Dec 2026 19:36:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
 <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
 <CAJuCfpEHxqjXz-8NmBkyZ-ASXvOKKy61NFf=xFDruMhgUtzYzw@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAJuCfpEHxqjXz-8NmBkyZ-ASXvOKKy61NFf=xFDruMhgUtzYzw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2F348C0018
X-Stat-Signature: zxb94ucj7xg1746dngp3mz4619d41xw3
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797852992-757790
X-HE-Meta: U2FsdGVkX19rTP7D/Tp/vKJEpG3VcdZOeZT5MLVbed1jPGNDu62y/Ll3MGDtvNVMJ0r6C8aRn6D0CqL6im0MqwGSY+d87GxarOezVBLeb1mN43Hr9H573yhn9F2AVbE94KaapgqxS6dogOKcK2v4d15+qaLeM5qwjEucOgIIGy9DSKwjcQ4kW3KL2VdzRNbw9tmt4Njc6Qt1O5gP4Q/yXx8aCA6zsyyuPlN+gr7Y2AXrvTT0jf8nmvtjWAlWY/FuyD1CEc6wjRX9R0i7SQTyFMe5UBbs9U73hKG1vlR0RGcjjxlNLC+Z2ZB14n16uf+PmB7um2P1Trc7PfBluLwlK23NNG70yWyqx7VfL/1sk9x4VSfe/oGKYUuNfNKb8lXIJcVds4hk6aBb8oZXNVAksCfgQmv516rapsHrpdrZCDdjZ9OMb7dBx5pH6Dv0ddRDsswEEBQ93G86sLcPC9Hu2DQa+Bup1IVw6S3wonkK4HYCebqYmpRoeS8mJKtIsEjBu81QDmcwU3CVbDA2mdRD72+yUB5KifaslqQndvYMcyDHJwBOwwuqxUzJYXK3tyNwC7APxWIyT6VsXeAT8pRk5Bef+i9/XHnH1wad52JKneWtAxeviXIhiZ4UqH1GoNKaJgh9eQb5s9KgwyEd2NVm8XTNEFqtXJrmlEpzX5KahLmv1PCAHW+9tRSngPm/VU7i2s2NMQwvvZ7nDU766QIBi0hCQtc5NiVLGFcKA8LmRsY9petDT28xT7gmjaH9v5a4E4HRGFU6qDkTP2+bCvsRiGSPLyTP4ZNZS9NOEGYOTgGF/94wAMIdOMzJ+s8q+jSobYvj/fPuX65ta5jpknYjdLDcKxp0/MoSI/d75nXZZpNXB6EFqirWDDEOjfz1DPrGOhOA7VmTRfE1vLf5SKQQ3RLKUj7EQhiY+jhWKD2gXslC5s6Nn1KTomUq1YE5PIYkLZ2wDM/b9+7MZZtEye4
 mXw/JDMH
 bJ3zG6CROM2dbW8Aa/XoeWU9Rr+d6iylSyG8ncH+VL5622WobnqDHF355fAusowmWFOqZB7AH1nXwjkr43sVodryl0mKKP9VcC6MRCahWyalX61njhlv5SdM2lEmh33jiD29ag0XKDCYdxGuZj7cWUS5Xy4HVylKWESX/nypT7UV0BViT5z/IsOxWmylEaJzgh7Xn4NM2cfHDnYX7Ye1h/Klb8RV73kljYrCERyi5Vga8SBzdlrKbyF2o10ucSaQ3z24DcIllY46cv8R5Zlvb0TGZcOXba0TXu7wwp9kqkNytPLQeBAC/ZR7l2BPiUIfaysZLvXC4ajKZdgv/B0x0xQgXFSDJmoLYuwAW8037ekMd8y+UDJyupUV9okx3LzTCYpZClocgq1qdX4mSEGVrLzK6cd/l5P6sG6fBleQLpb4l6m+oAIkt6pXF/kHqIW9d9w9BbMLeikOBTHkA9uydc8Wutc7ufwAzM0OlUjPvgyiSKXT4Y5xaSOOCO4nlq4/sR9qUWK/zYgEX1EwTTaoksLxUFU0MA5Y4c5rTEONqgPWZwV/yj4le/RQtFyqiVfia7LC/Rys/cT7We/L908lBa6ivxW5+WqcvrCqT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/12/19 00:52, Suren Baghdasaryan wrote:
> On Thu, Dec 17, 2026 at 6:31 PM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> Hi Suren
>>
>> On 2026/12/18 00:48, Suren Baghdasaryan wrote:
>>> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
>>> enabled, so every percpu chunk gets an obj_exts vector even when memory
>>> allocation profiling cannot be used at runtime. This includes:
>>> - when it was disabled with sysctl.vm.mem_profiling=never;
>>> - when it is not enabled by default and was not requested on the kernel
>>>   command line;
>>> - when it was shut down due to an initialization failure.
>>>
>>> If kmem accounting is disabled as well, this vector is never used and
>>> its memory is wasted.
>>>
>>> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
>>> instead of the compile-time check. The early parameter is parsed before
>>> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
>>> be turned back on after boot, so profiling can never get enabled for a
>>> chunk that was allocated without obj_exts. If support is shut down later,
>>> chunks allocated afterwards have no obj_exts, which percpu allocation
>>> and free hooks already handle by checking chunk->obj_exts.
>>>
>>> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>>> ---
>>>  mm/percpu.c | 3 ++-
>>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/mm/percpu.c b/mm/percpu.c
>>> index 3a42265a79bf..60439d34040a 100644
>>> --- a/mm/percpu.c
>>> +++ b/mm/percpu.c
>>> @@ -68,6 +68,7 @@
>>>
>>>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>>>
>>> +#include <linux/alloc_tag.h>
>>>  #include <linux/bitmap.h>
>>>  #include <linux/cpumask.h>
>>>  #include <linux/memblock.h>
>>> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>>>  #ifdef NEED_PCPUOBJ_EXT
>>>  static inline bool need_pcpuobj_ext(void)
>>>  {
>>> -     if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
>>> +     if (!mem_alloc_profiling_permanently_disabled())
>>>               return true;
>>>       if (!mem_cgroup_kmem_disabled())
>>>               return true;
>>
>> Maybe we can push this a bit further. That way when profiling is shut down,
>> we don't allocate the codetag_ref memory at all.
>>
>> That said, this is a separate topic.
> 
> Hmm. Could you please clarify what exactly you mean (possibly in a
> separate thread)? codetag_ref memory can refer to page_ext, slab_ext
> or both. Do you want to skip these?

Ah, I was too brief there. I meant percpu obj_exts, i.e. the
codetag_ref half of struct pcpuobj_ext.

With profiling permanently disabled but kmem on, that half is 
never touched, which is 2 * unit_size per chunk given obj_exts
is 4 * unit_size.

I went back through the list and noticed Vlastimil already brought
up this point and implemented the optimization for slab. I think we
can extend the same idea to cover the percpu side as well.

https://lore.kernel.org/all/20260727-b4-objext_split-v3-0-c29ef0f1f257@kernel.org/

We can look into the details more carefully later.

Thanks
Best Regards
Hao

> 
>>
>> For this patch:
>> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
> Thanks!
> 
>>
>> Thanks
>> Best Regards
>> Hao
>>

