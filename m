Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2A3C606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ws+yq5pl
Received: by kanga.kvack.org (Postfix)
	id E98A96B05B3; Mon,  7 Dec 2026 14:10:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E704F6B05B4; Mon,  7 Dec 2026 14:10:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DACF26B05B7; Mon,  7 Dec 2026 14:10:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A9FE76B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:10:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 33FBF1A08D7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:10:26 +0000 (UTC)
X-FDA: 85518128052.28.C924568
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3412B20016
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:10:24 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ws+yq5pl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=shalasheg@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670624;
	b=V+SJJgIzxJ+/x3HXZIg136yiYpNM79WvT+W/g1o+hckGcH8uQhpkNIYjHi8yl3JzHIO9dg
	Hrgs9r7RFAH9uQlE4KMQNprQ0WNVJQBBQnngzKdcC+v77G7pjg5KxOC+nI8Nz/R6NuU5uo
	olR9gFX3ES9LV81KajDRkf5Q91LCU0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=66o49VYEF4wER1zWH6GX1M0eGGca6S2ToU7pOlf/fdc=;
	b=jwOsGTpW4K/WjqNV8ZPiZy3z56gbQRTN5AXauC50WWH56pJJhPCdhO7SUdBMGdFI8nLGng
	ZvQIrRhfvqKSlCzJpPx9+5zvjOj8sGuRXIpf/G9HXXvc0hE1E6r2U5ZOXhbkHQyhlyIS8+
	c1KuCqmWobFzGBv6oVijbDhtx8NLBfI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ws+yq5pl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=shalasheg@gmail.com
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1056025e87.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670622; x=1797275422; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=66o49VYEF4wER1zWH6GX1M0eGGca6S2ToU7pOlf/fdc=;
        b=Ws+yq5pllFFHAMiC3wFRyzTVI3rgxuYTWmGcpyxgCWCF/VUl9DcCsPe66UhdHpKGOC
         ZrHcP9jrqbAPbY8WUtd69x3IKhfZC487EfyM64yiD2JtMRsYKgTKnPdK7pgswFhc70Ft
         HFE8Vu9EZi1RoT9pNyokI0Ia/t31MS5gEUgHXmvbbg5p4TxZIV3a7LrI4MchodRixNbH
         4+9zKTxx/oX7JIC1wF7MveLxnpWzZxwRLhex1qS5Buv3z1AsfAcZ2xOg1/G2CzYPipRR
         PJlXGO4se4B59U8yZjSFFvXHbOTTpn6M97xdQCiZ384FZcubISaOIhbDQh9Aka7RdFfm
         BKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670622; x=1797275422;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66o49VYEF4wER1zWH6GX1M0eGGca6S2ToU7pOlf/fdc=;
        b=CoHJJL9O0QafJ0E/0dpWg0NRjgR+CSBmnaewV38+7M2QsHP//7pAUvsLqzZ5tuAYo6
         Cdq6WsGqz8e44DUwO35eDnUWOWt33TofIyOZn+aVzMowK3CC5zxwJsd0zpsaNPZSMRC3
         eW6HAYaF8QG0iWMOFDNNTNz/5nyR/9Rj0I1orm5m2RHcyLQB44m4QUlaFKlSXQNHu72j
         qSiRMAx6JMUdY+/aaPvi4jZa8MrWko0ZGDpH/x9qowPV4USz1pQlWvnXffc6dm8hMd/w
         J5UeYCZhDDTo3TZSrixYair5B03ORFJ0CRZt2cfRnaCDCg0iLLeZ0ST8Cet6JG73Vff4
         5MYw==
X-Gm-Message-State: AB4q+uFFoUveqzaAv7vw3vcV6huWNoIDSQKnAPImDtrYxKut2j+e44IR
	tpIdc2ZCVUmutxOS3WqwFwBkFmzWJ9A+skZfO8pOTwXSTEsVZ67w08KM
X-Gm-Gg: AZFdTZe95w8RKJbx/qpUkkU+f+cZnb1jtVpDMkNtxUQqc3kBlxF7acIrzS3Ry5Rmps1
	TGwDws+h7p3OYdL1ddry1kX3PZuNi1pfhqH+6pY0rm1GSi1qKywYEkQtFDFvDQceF1PGGZCKAii
	qTptRKK4NCGh9JpUrozUQ5ZudxZyyThAL9O1INQUNX0ZHffI1E94OraVgy1zARLn/8dB9rUVulM
	LRg5id3lRhonC9XKwbJgihMqRW6fR/a1sA60lwGipd1vPBQ4sFWUBiWKCG3actDLtYuqtNGM0hf
	5Wf/gOQIVjdLqyNg6eRYrHHEETdBvxfiJDu6wqIQ7culjzgUOObCqfKZO1ANegLpw2dx4ermfcM
	2NBlJURVkYDjsAfg3vmVPBgWcO+pLzh1baaUjRxAKyIKYf6g5nJaPgFT5k8tgibNnAkgXXoZ4dI
	Rj6iDWvKfTiioSS6t93RKTEKG5gOu3KEsmrylroEPpg8L0uY6dQ/1A1MEDSZVf0VMaBQRKdCdH7
	ahUMGFMJ20uJtydSUWMgHt7SmW21KaFPYxC0nWC6rYSL7MpHvfi7TKCvcbsg/cDKgJ2g7V1Y/Lh
	2TBRDo40RZr4Vk3PCK0v1dT1fly+DSLWtCpXPhtgfw7fofvIs5fhAYLG7bTfvOg=
X-Received: by 2002:a05:6512:224b:b0:5c3:7f9a:86be with SMTP id 2adb3069b0e04-5c385f424c8mr2601086e87.2.1796670622230;
        Mon, 07 Dec 2026 11:10:22 -0800 (PST)
Received: from [192.168.0.103] ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a1e7ca3esm713034e87.10.2026.12.07.11.10.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:10:21 -0800 (PST)
Message-ID: <df5c7ad4-c2e8-4c2d-9198-e3c9ff8a99dc@gmail.com>
Date: Mon, 7 Dec 2026 22:10:20 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, dennis@kernel.org,
 tj@kernel.org, cl@gentwo.org
References: <20261207001028.523644-1-shalasheg@gmail.com>
 <20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
Content-Language: en-US
From: Egor Shalashnov <shalasheg@gmail.com>
In-Reply-To: <20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7jnia7qob1xc4kozcrctzitysqi7tcj7
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3412B20016
X-Rspamd-Server: rspam07
X-HE-Tag: 1796670624-757528
X-HE-Meta: U2FsdGVkX18uGj99KS9gORvY985jaLbWbT8vl2sV+BHVVI/mFQ/VEkyy0doKPrpWLgqns9WBK/sRXbWnzODuGTr0McdLQov8UzQVA3mHHnaD/iVAIwIu4ZFDtOKMfjqjGXyEPOkgesFmhZVsV+tu/2iWdDewXBLl2lDmUn/+fUMrJK6xzattLQnOWSvW+Di2nB7ulmjpF/scPo9Kq/naKIK9l78ahpeq97HfQbScQHpNwSemgyzL37ITo+5/Ip82fnMLWjQmgR56D76SRsDzORnk/YLDUJEk/ZE+juIld5AG1IDQ3+q39y2dA+2sG76nroKgqGVLRvTOy8kPUutcYWUyeePJlFxcwMRgYjDa8Gm2NFb8kFyO+MPvEcMaVi4WvXS1l5qKplKh2BbZuSuQPOCHZPyDQpYcAmNv8+OGIMdNMEzZEAziJSSVmODUshGBEWfnhyacXzqBLlxw7lrR0PFXbFMHhboGFqBKO8wxYQlR4vsD151eNjjVEfXqvVdCxg2Lp1AGkl2SPsv6shbtVME8btNpsUwlW+58pXujNNE9BLMkdHnem/byxUJNmbZ/FJQac1TvNYzMFiwK4kngF5kWRgBulGn5gffrIVZvvvRdaF9fXCAxtURy7Uf0Kdf2cmWTD/q6TVspGiZKsdMpJjwX1Flq36+v3HXTM+98f81L1PaejUQ+rHgFzCi+rdcUhsOY8h9Svad18I0kXzEwjioykRzqRTkXBuIbZBZjVIAeSQjPxOFgbnISoqf52v8IROnSWqje05gwKOJS21fMhbPYZlL3sYA5vd+Dw43DbgPb6HJWMFiGH3W9yVUhEmf1ZDPPxc8+bmolzoidXDBWU7YO0O/xcyPA+R6F48mI46G1A+8Dqk5alap++jeg2fJzQxOiZTJ/UNvhuy+pVCXT+hoigp/C8kpbo1wow06RSUGiU1WipOxEQDu+JsJH2NiFaMTu0us47hyxkKagwmf
 I1YZUtqe
 K+uO4BmSwIRwkd9echrC1XrCkjZiTZrVftE4PW2m3wEgTjcl+NNZILSHQtAMGMMxkpRNnGsacUcdABBwy6gJJl9DxCXxO1Ba9JKsFART1fkqCUMDnaGImBQhbpUOMoSJ5xbYBfTyGx2HWR7dZpH+xuvUO353gdOyojMZ+q6H13pI+6Bw5w7ys1dRF70SLcKNj3tFyM/7dfSjp075ytcspD+X99gamERXlZ/2Z+IiEJaYa9jawENM/C5yolbYo2qrLVjGcbqFO/+jykgR6luwfWM13uoLVDqRYsJ72jFiOr7nrzEw0VEpGoE3YpMr9MVpuEN9NnhFb248FQYp/4owkaeVnSCOIcLcK5t1QpLaSIfpaWzGIGBpiE3HN9pMNbRMWtxyjtK34Xm/UEZtEVKnoKdHbfJqsFhSuEwGsUIOmWmn3CWrB9o6j9FBFovs1jOPlOccSqUlyMlTU+spEFCiK7xCNZ3LanP/h2bljGoG7Dk5PgltaI1r321loVgWp54LrmCJyk0MBiZv2oE5yByuXEheqMs1Ryejn6fCp0X/o/GKertYBQrND55hoxkoPtyYo18vKloMF48GZss36TTNniAFQdl377pO/tNruisDoz6AcFRJyuqQBtcqirYx3gla8ur8i5rF70EbN2bJs60+eBkiIKKdLwFIf1q8A4vZsi7TG5h6ntpyBw8FgSwWwLGOtk2tiTOJqFCGFaCaZqX7Faa8rZWohBoxRGfkWw/WNyoUr4SuN3kxRM+JKAQzRCRJRkdZgXtbOGVUJ4WI0ih0YTCDWD6a/st+YjrvFuc9ZTZ7ogY0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/2026 07:15, Andrew Morton wrote:
> Could you please try that with your discard test and tell us how it
> compares with the Locks64+WQ64 numbers?
I tested your suggestion with the same discard workload.
Here are the results:

Volume (TB)    Locks64+WQ64    wait_var    Speedup
          1          0.116       0.104      1.11x
          2          0.207       0.212      0.98x
          4          0.390       0.386      1.01x
          8          0.668       0.682      0.98x
         16          1.312       1.340      0.98x
         32          2.354       2.456      0.96x
         64          4.946       4.762      1.04x
        128          9.532       9.405      1.01x
        256         19.501      19.822      0.98x

My concern is sharing the table with other subsystems.
__var_waitqueue() uses the same bit_wait_table as bit_waitqueue(),
so this includes wait_on_bit() users as well. Existing users
include buffer-head I/O, inode direct-I/O waits, NFS/SUNRPC,
Btrfs and XFS.

The wakeup path in your version is:

percpu_ref_call_confirm_rcu()
  store_release_wake_up(&data->confirm_switch, NULL)
    wake_up_var(var)
      __wake_up_bit(__var_waitqueue(var), var, -1)
        /* Empty-queue check: is this hash bucket nonempty? */
        if (waitqueue_active(wq_head))
          __wake_up(...)
            __wake_up_common_lock(...)
              spin_lock_irqsave(&wq_head->lock, flags)
              __wake_up_common(...)  /* scan queued waiters */

Here, var is &data->confirm_switch.

In particular, the empty-queue check applies to the entire hash
bucket. An unrelated waiter in the same bucket can therefore
make a percpu_ref completion take the queue lock and scan its
waiters even when nobody is waiting for that reference. Address
filtering avoids unrelated task wakeups, but the queue lock and
traversal are still shared.

In this particular test, the two implementations perform
similarly. However, the test does not measure the effect of
concurrent activity from other users of the shared table.
I would therefore still prefer keeping the waitqueue table
dedicated to percpu_ref, to avoid potential contention with
other subsystems in either direction.

Thanks.

