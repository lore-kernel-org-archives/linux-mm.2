Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 085FF606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=Ly2BSHPK
Received: by kanga.kvack.org (Postfix)
	id 1D6546B05B1; Fri,  4 Dec 2026 16:18:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ADCA6B05B5; Fri,  4 Dec 2026 16:18:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C9716B05B1; Fri,  4 Dec 2026 16:18:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D064B6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:18:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5D9D84051B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:18:14 +0000 (UTC)
X-FDA: 85507563708.07.641244E
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	by imf30.hostedemail.com (Postfix) with ESMTP id 933DF80014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:18:12 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=trailofbits.com header.s=google header.b=Ly2BSHPK;
	spf=pass (imf30.hostedemail.com: domain of artem@trailofbits.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=artem@trailofbits.com;
	dmarc=pass (policy=reject) header.from=trailofbits.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796419092;
	b=MUaZgfy/ITHpK4S9m7EZYRGi2IMVflyWcCsUuJjxVzLWT4WgYGYTbuMXKFrOpyZBAOMQE8
	5YqWWjbzK2Ii3u/VscY+9POFna342Rs9CKQBoQC10ojyq5pZVbv7AQ3bSlfv8AnICVf5DM
	otLOMTToAJVUoIrox3274NHqM244Nns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796419092;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=CURIHkoZshuQth7dQAqT2fxUbCosMBKsIfrzfL1uyJs=;
	b=g1PUEAo0r0Lc4AX6lK3GbmEEFl0zYlEOWKq5+5ynDA4hd8K2CnVI1e2IrGpYllaC6/b1Kj
	I0hH0txZu9cmvXsXSEtLlGXWzdIC5aAsmnirV07KvQdOtfnfxKY9bv4O4nwnyjSHoUcD8K
	65H9enYfUCQN+ZtHcDrPMMhOsIOYYnY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=trailofbits.com header.s=google header.b=Ly2BSHPK;
	spf=pass (imf30.hostedemail.com: domain of artem@trailofbits.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=artem@trailofbits.com;
	dmarc=pass (policy=reject) header.from=trailofbits.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso1354855eec.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 13:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796419091; x=1797023891; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CURIHkoZshuQth7dQAqT2fxUbCosMBKsIfrzfL1uyJs=;
        b=Ly2BSHPKFMGaBSWpsn7hxnqCaHp0ZCrAU5J/qh6nOpM6Ju0DNZOa2MqEwfekkptysm
         Kl4l86uPjtvSNYI11aZll01VgR1j9vd5N/eJG5joa5rnAv79/aBUXZnFissYw/6UIRJn
         VhSIr1eQ9CHUO9sNZr+SScmaaZlVZ03u8Y1qU5S160jjRAaMieWs9eZkHeK1Dmx9Udcz
         cwpfRb/AVKmDw5GKkYxCGLjgi84NLkDuf5jvMxCDnAF7U2kft6kQFN+8NC0Mmb4NstSI
         iKj0dsWVQ9YY38Ow6D1+YmJDr9nt5uR3RtiQxvbBweXkHT1lyt3qf/0q41rWxoR+hwtc
         8HKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419091; x=1797023891;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CURIHkoZshuQth7dQAqT2fxUbCosMBKsIfrzfL1uyJs=;
        b=EVL0dT9BdxCEpo24VVO3CPeAbN9rLy70ZawJoVq0JZPT4lfr6ZQEfYbPcuV//6YeQ5
         ciUsUK3V+SbESRHMuTq1I45kj1gWU/hUD9ogXtrP+4f4ntZAK20MJA7GmJB5CQbIk4AB
         04I7RIoSwZVxxi1W9Rsh90T5yeF7A67f+FJ+PKSTubBdohCatXiNE5m1q3G3Gclb/mxF
         VXjZUt10DuKpu1ubML5/gBIRyq6o6bqjs81EXJqcb23QGJgNLuGDejm3kOBRNZfHH30H
         5gneMHjrmFmucFq9Kt4jmqZBncljQP3AuV0E6haL7IUJDG+6LutkFVrlFdAWLrW/x78L
         SHmQ==
X-Forwarded-Encrypted: i=1; AL+hErGRpVRzacF7wh83XrJTcc/t6D7m6SawB0otv6qpU6yCwUKCrfQ8v5p1rI/ogJeC8zeQA9WvKEyaqA==@kvack.org
X-Gm-Message-State: AB4q+uE2N7b8hdf4F7ojEqMXOcuYHEME2php5fAsZtSkYWJ5wodt5w5W
	LJvVGnKu4QiH5prrXE/064SK503mPMETzUafzT9D0IZEM5FXUH57XCRqP2aMKqkNRCM=
X-Gm-Gg: AZFdTZdkTAASs4XhHddyvezjHolVZsoyUip9rwa2pVAD7+3snSR2nm6DLJwj7ZBVOVV
	P/+ZEMKvDRs1hlYj5rsHkCCGe4nazE6dfbRX8rkecfqWCGKZU1WXbggl0SvCq+n/GvKy2xCy1OM
	dO4l2fB9BnsQlG+NZMbQ9JVQTp59kpiwSlGOKKjNV+ufcB0YwaNIv+bN93W1ZDMcNz0/ZH7FSMC
	urivV66I7DHoFG9xWzvlHkvJT3mS8fTB8WMjs0l8arUb3ad5iJQ4X9NHheEe8xSbKgZJlfKOup8
	Fmiyq/OQ9CAKCNOkOI6l/b71aXL7FhV0vP5njMBXdsTVSW9Pg9XxJj05mugxcJ6T3luWdnEfoxt
	FY8p8aLIQ7sAGx2FGfXtlrRQyQWJQlFbo5YjT6YDOhevFpF7H9F/BNuhIjGn2iyzv1fHxg3gzLw
	kO3OCLvZqbIiidOQhZza+PU8AawCEcobCDZJpu+75ae1kFxzN1tQAzVfO5bn09mmSQFKOxumZvc
	l83DNfJhVB0F3oSL5LlxjBlmBoJb3igjBK3a3aGtGNuAvtz4S4EVJ1LlfXztp3Ewd53War6K8E7
	G6Ic1rTSE6xhUTy6SjWZH5PBchYqzy7M3rWPZGORDB2MlPbws5QbCbCBHO5ooSFhdogWSmVF/YM
	Qa3suw4A4EPMKFnsRug2f54FhMUw=
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr8104549eec.8.1796419091254;
        Fri, 04 Dec 2026 13:18:11 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:5df4:147d:1396:804f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm11098929eec.5.2026.12.04.13.18.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 13:18:10 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: lance.yang@linux.dev,
	ziy@nvidia.com,
	david@kernel.org,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org
Subject: [6.18.y] Please pick the THP migration deferred-split fix
Date: Fri,  4 Dec 2026 16:18:07 -0500
Message-ID: <20261204211807.9645-1-artem@trailofbits.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 933DF80014
X-Stat-Signature: kjgxsq6q9e5wgqfn6x67wtpaxpj9cqf1
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796419092-708703
X-HE-Meta: U2FsdGVkX1+VrrYZip47FgxDrpVnyfoZ7yIF0F62pdov+tbDsTZgoiHWZo3YWIoOqsLXm5Yo+woQOZV7pkNOPrAHeWj6zbndUuojbqnDo2sCJZ9EMb7X6h38ww16qVdhNoUNEY0//WD25x4I7Y73hzLWMjBCwbeXAd/wiHDwx0hv4fGfvkP6+Pk37SvqnA0dniqTthlEVamR1R60K9lmpmwY3OQLQP82kAG+onzZM6qiQ0K9dc+VzE+SWdMYxzT4W4qsn0+P9hKPF5qYOiUuKGm5ufhjnscVgDAp/TVt94Fo1pEONP8JshMEvH++nhHUqZAM/9DSQ2UVV4bVVqn0L1nzEVeIAZ7CC4GR70Yz8h9QhYWqH8VfkIDcB6ANm4ijocuBdfHdOHS3J54OVQQI6ItQ6HmgzFUs3Amu98cdK9X0HaQZGdw1rkNdKieU5b53aFV96v45vxCfa3tE4/FTbdPPemQ5aFVdjx9W4ao89UUT8rm9nsyy53BAGAKmpKYS5QPqOLHN36fmW4L68qJR0s5h6pmZZm/3ctqCgLPFIzcWCc7wRQpAthJj7XEHOWXmxXvkqp1DL8Vl52fipc6akxi1gx0wgx5Jm025LW96LUtmqzX1gByxdX+h+8HM8xSHATo70kZlKWIQZ6jpA0ikC+T7ff7s66djcVkhywtyF0tpBvDruwwqpWRv4JPnLQuvSDdNmtNwA5kvLLhYldgX0Op6YOUzgMrDd9SdUw2g4Pz5wjV6KVdraNOBdFPhG8z4bKGEPIu0KfjaQ2jGM4z5rEincJvQf9K/EQ9KJhDqo+bEYUz37QcaHrvQiaygaQgkT+OjElt7Dc2hNa4D+RLbnzzP4jAn7/qtFM2QbQJvnXQQNgj2MqbIq3FYCvv2A+2uq4t5lemuprk4CCj1ALLVkOdl2ap0YD5/812/hoR3+b1v+Ti72UEbPi0sZu4Scm22p2mmF8T4CCCcAKOg6d1
 VeD9dh/7
 9VqGx9mvgED+/FcxOmiN1t9L8CQW4FbAx+0YTMgQ2aZURrt4YEPgXFgneIORZcGzMcajiHfcIoLC8lyJTSijbMW1rl95ShAuIolAGfa/Z+XutKEBCOrLAZAwhgfcw+rWJ/7uKvHm/Dewqz2CTl86JkB4ez50KPKjaGWW06dnKqnGFxI8O7hQ17G3pPT2cmFLUaBoLn/P0nmUCiy6UmlfwEvgwoRuxkiJU8WuOu9u2B6nHOhdVLVo7AGarJ4I/kEUf1yhGcUdBpKBoh22qTqp146Hh3Ebp5HudrFhtc/zU2X2sUtp3BUWtKym8VtLQ7xtbRWss6dDRJFAnbww4lnRq1YQu8uZ7B8qysjxgMVnU8LLLUDhXqM5f3GqjDhigA0sJHXfZy2W5XUU3oo4mt4gRNqSRMvGmzAgYuhViHEZ1wQfBROFHo27L8V1LktP48wUYacP+mwrk6g0K1xNjIBBgQSPF1FyfxCLKj3QPvBlFuYQmMj6tK9peqnZsv8VfAwhppy9RBvom5GcAE6ozH/1mbGCgcJhdMFSFjkg7BV2Ghq8tTUm81wzenjEJj+aO129xOYYAypirLMvkfNaQmV4d5pQTrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Please pick the following commit for 6.18.y to fix CVE-2026-46017.

commit 3bac01168982ec3e3bf87efdc1807c7933590a85 ("mm: fix deferred split
queue races during migration")

On 6.18.y, migration restores userspace mappings before requeueing the
destination folio. A concurrent unmap can mark it partially mapped and
trigger a warning when migration requeues it. The fix requeues it before
restoring the mappings. It also keeps an underused folio on the split
queue when the shrinker cannot lock it.

6.18.27 includes the migration prerequisite as 944a6864aa06, upstream
commit a2e0c0668a3486f96b86c50e02872c8e94fd4f9c ("mm: migrate: requeue
destination folio on deferred split queue").

Both shrinker prerequisites shipped in 6.18.51.

commit ad7c7f4576a5977b4ec4ac5dd090ab3f81ca7c6f ("mm: thp: introduce
folio_split_queue_lock and its variants")

commit 776bde7caf80f6af72b087cafe7d9f607b14716d ("mm: thp: use
folio_batch to handle THP splitting in deferred_split_scan()")

The fix applies unchanged to 6.18.66. It is in mainline from 7.1 and in
7.0.y from 7.0.4. The fix is also missing from 6.12.y, where migration
still restores mappings before requeueing the folio.

Compile-tested on 6.18.66 (huge_memory.o, migrate.o).

Thanks,
Artem Dinaburg

