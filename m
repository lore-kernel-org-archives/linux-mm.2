Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5FFD606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=BLzhz83I
Received: by kanga.kvack.org (Postfix)
	id B35E66B00EF; Mon,  7 Dec 2026 23:46:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE6E36B05B3; Mon,  7 Dec 2026 23:46:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D5B96B05B4; Mon,  7 Dec 2026 23:46:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7C5336B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:46:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2C13F1A0A91
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:46:55 +0000 (UTC)
X-FDA: 85519580790.15.CC74966
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2A89B40006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:46:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b=BLzhz83I;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of 4504.82.1b02ef00004eac95.7a189058f49bd72f7a3295360e667a69@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.1b02ef00004eac95.7a189058f49bd72f7a3295360e667a69@email-od.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796705213;
	b=TpSnW3Ix42YwQK1pekZD0ISf0ZsJq6sGtR5qahwI0pQmlxt+ZdkEtUoRXKrk2r40DDBSG4
	x01P1wksZXpOkIxkWDdAhhjCpIj8cFOPPTyOKSmYWmoHsEuBH4vRZVJL88oy63uLnVVuZc
	PB9W7V4ZEkAF2DTHBK7oXFrrPl9KI2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796705213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=92n1ez+t7jC4+sqIL6OLKpQbjRJggeni54Z7BxW95EE=;
	b=HsaF0DPKS2R+5L1QbaGl7On8tD9VmPhx7RLfE+LGOVcfjGuUO+ZcwQRlaUMBMXdrs+uc+V
	V63QXxiPUkf1xiA8+yKqNyOFugYnkHwNV0ujP28nH4NKCQzbbKxLCmFN5cW6AvQ3S8cSGn
	1887jQ9kjNDVVzovdtmaeb9GGzT9uSw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b=BLzhz83I;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of 4504.82.1b02ef00004eac95.7a189058f49bd72f7a3295360e667a69@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.1b02ef00004eac95.7a189058f49bd72f7a3295360e667a69@email-od.com
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796705213; x=1799297213;
	h=content-transfer-encoding:content-type:in-reply-to:content-language:references:cc:to:subject:from:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=92n1ez+t7jC4+sqIL6OLKpQbjRJggeni54Z7BxW95EE=;
	b=BLzhz83IkCTXVYwHVhe/m8cbUIFKSPRSyb2r3rtQycWTuYAnOykyq2XfK0iMtUy1zv/63/LOVYJg7mwqmOsRM/udrSfb5E9ERrxl54M4xBiHiO/DR03A94gOYDS89I9A5hprpCCWcGI354D9GgDECNM3zdtakZ7NLfMvQXrtImM=
X-Thread-Info: NDUwNC4xMi4xYjAyZWYwMDAwNGVhYzk1LmxpbnV4LW1tPWt2YWNrLm9yZw==
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 4C3482CE05C1;
	Mon,  7 Dec 2026 23:46:44 -0500 (EST)
Message-ID: <6cbc9ef9-925f-4e23-9888-9381f7c5d50e@nalramli.com>
Date: Mon, 7 Dec 2026 23:46:43 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Nabil S. Alramli" <dev@nalramli.com>
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, kees@kernel.org,
 akpm@linux-foundation.org, acme@kernel.org, namhyung@kernel.org,
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org,
 irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org,
 shuah@kernel.org, oleg@redhat.com, elver@google.com, brauner@kernel.org,
 tglx@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
Content-Language: en-US
In-Reply-To: <20261207025825.1253994-1-dev@nalramli.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: an9sur89nmqjigrp5xa79kipff1tqp4q
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2A89B40006
X-HE-Tag: 1796705212-152960
X-HE-Meta: U2FsdGVkX19th4bMoy44WTSODakQ5vAMH3aLdwrpBv53KqdJujXdW4j2ZBcHHLckPhKqwwUo0w6ApuLHG0mjtY/7nuBc00E6Jzey2yATnpKbIU324TlGOzj7iUlROex2CqPTE18sQ1G8a8NsiAdk3BNg3kIjki7sgtM6a/0zgJaCa/czteGwddsmzJ8cowBHxgUfrykcD5+64KlmRGFfEl0Kn/z03ND3wwh1GqcdLQREzJXtEQFrP0D6Fu1G8pbJx7EiJWhgswnzhbwLsXpPk5/RD22ryXq/rge7j4hebOwbz0GNFT9iaGO16VuIEIXAggDDgUFtKFJeHRgzE27gUp8f+brmHsl4CpSU4nrA3HpJ/hyU/V5jnFISifJeidc2ZTJwdszLZy7dVzSPFlh6HFeQDDfsP2gSicY1HUcg22PcAkxCzdMJ8Rd4MkE2QVzwGK4jyI7O2ESbEztLx4gPt+3XN6YGZgvX4pbSUp5fcIQB05mQ1ta4u90r3k+MI0qQftTELf/GojialXeqP1yR4FD9gBoXFm9z5cyr2s8tModDUkp9TCeQi/58fBCrMgyLb/ysqI5SlAmmD81JhcE3H+qOD3nfbkU7M+kTQ8vNUi4S8yWghXhUhKSmtzch/gQgbX68BGJu4MbsyS9rjlUWHMY5dYBVX8PrkURcbp0UyhIKulH1yEI/5RlaAhpxJmsYw/s/LP/ledfUWdaiAGB5geLCaB6Mmd/LQPWh9TwOqyqyfQVIM3lunqFDd9Mt9M1GNjWA1vA/81PYmL2TmGquL25pWvKHKHiSoNDT0RQ6RM449TgT47IgWudC8W2RgQ2ZNZDDHnUGF72lsfEBK4okEMaPjMB9EHpx09BxKJRtG5pkaxlrA8WOCMZWclwdq1QzdxvpBlKqy/GTsbqKwVUzBL6dFIFEL5cgiOgKFXM8OWH6dPBRUGL0M+C0BDqXgeZkiAN9gsRcZ9skg0PfDss
 nFUmJpsK
 FudbX16Cu13NVAOOF868SIGW28UOWmWHFTQcrtS6BSSF6/x4Cn6BjM70flFFJhbmeMAqg2OJETirLAylmr1bZ3DU1DLrTbjrVjnvmbphw7d4hlD3PJrcewzNduDwJjZTeLjvFfP1XMu7NMAVJKLZhs+Z+rQCyZOygBXD4yVBELv+fwqgFYA1KIx2jQ25EFgjU5lww+T43vKVViUDK39GkrQZkIYwapRaWHRhw99LbeHt+hHWoK+7OwodSasvUSoU7waQSELzE6dngDQqlv2EaOu36eUy/IQIzW8ucX+dvZvUvl3dk2ZMtvH1+e7T4bAm2zEctSs/KeLGbkMW3fI0qqdXoH6bB0QROwnJL27clNTzVIiOHnKI0OctLY/1qFIITgJ522MF4udaRyEghuI+SordBIy54xYV8yjVbAyFL7pl/SfQAMmL+Hb7q0AjmYFgf2x/DZm7XQvSPUEjD6Dy7iIB1R+FB1UawZhTmN3nD0ZKHk6dbFOM84cLjuwbg2utqz0EkFqxl/F21mRzYMGoT78jqAxnc53Xp8kyfPkzyeOkRsfQXvEnDU8hHHAUUyEHBeqwTP4mq75S9VUn1zD0VZXIMfY0YqZ92oaW8PRGUx+aI8IIzhyeCU5qIvO1lQRdNU5ApHVFrV6PYZYaa2BElZ1RKrorZfb0ucJ4ZZQdwX/4VQ1Fq5BgUKyizvdt0o3Bpy9haD9a+8VHS15j9k4pv5/uveg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> However, once we introduce memory pressure, by using a larger buffer size
> for example, then we will find that the pinned set significantly
> outperforms the non-pinned set:
>
>
> ```
> $ ./fadvise_pin \
>   --num-threads ${NUM_CPUS} \
>   --io-buffer-size $((4*1024*128)) \
>   --timeout_s 10 \
>   --writer-init-disable \
>   --writer-disable \
>   --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))
>
> ...
>  INFO 2026-12-07 01:48:44.759    fadvise_pin.c:961  - regular  \
>    writer_ops=           0 reader_ops=     1447001 
>  INFO 2026-12-07 01:48:44.759    fadvise_pin.c:963  - fadv     \
>    writer_ops=           0 reader_ops=     3283220 
> ```

Correction:

  --io-buffer-size $((4*1024*1024)) \


