Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AC17606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojjqlD6i
Received: by kanga.kvack.org (Postfix)
	id 640AF6B05BD; Fri, 18 Dec 2026 12:09:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F0D06B05BE; Fri, 18 Dec 2026 12:09:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 490C96B05BF; Fri, 18 Dec 2026 12:09:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CD8D36B05BD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:09:10 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4E4741C329A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:10 +0000 (UTC)
X-FDA: 85557739260.07.E9C3DCC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 987801C001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:08 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ojjqlD6i;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797613748;
	b=faaG1QEKkdNjqTkQf/HQSJw1SDnDmlkfPmQyg8LbhDxJnKrezCftV4iJOTNPQGadwGmeMj
	1wijTr0hPzbmuS5ZJcH2MeXf3VoAxmLsB+gatUTH/Q66KTrTQlvRlk1wCQzQ7y2hwJIOn2
	8DQf7pSgVzxygJAmImC7gz+k6XY73jk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797613748;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ripbo+Zieghzd7iR99OnYrVMJT8u6guapHFnDso0K7s=;
	b=iTWhVVgqrBOhavZZ/HRMA6uGggSDIM7IjCwj98FOfx42on7EZVieDeZLh6l3WukrDFQ3Sq
	ncASoyPhc8ry/DMkSHIVKqfSGmtaweQ8JWa6+vV1QXCw9i55A1KvnQYXuhcGfvSct+7Kx+
	609/E9n44K75A61Jxmca4+dxanlw6m8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ojjqlD6i;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51B166148C;
	Fri, 18 Dec 2026 17:09:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3ED1F000DB;
	Fri, 18 Dec 2026 17:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613747;
	bh=Ripbo+Zieghzd7iR99OnYrVMJT8u6guapHFnDso0K7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ojjqlD6iszcNyx3cPc86VHWeqUnVAWt1cuInmrdPvvCYhv0f2yEHl2XhXfd40lE79
	 0O/SYMZgYYTUKauyLnFi62qjQa6TmPWg4Ym6ZYBZ7Hk1G7W7IADKtg2ZEs25BmHFLS
	 ZLJS4AS1J+u7s54tZ1fKf/RfIAHWAfHueekzd2rE7fgqpC7+FsVBcjVYzYm5sc3co5
	 9MUGtN45G/JIAzbHnYl/0IquubZ8+KPKohERtHzKg+4CuNLZqhMq/y0DZq8zwknokk
	 6mFUd/i5e5/trB/Us2lLewAMFi9WplKJz4oZ+/VjVmzYi+ZVFJaOaB7zj90fvOdVBO
	 thzTfHaUfBa9w==
Message-ID: <sashiko-outbox-278270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 6/6] locking/rwsem: Add KUnit tests for scheduler
 priority boost
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Andrew Morton" <akpm@linux-foundation.org>, dsterba@suse.cz
In-Reply-To: <20261217170850.3003141-7-penghuang@google.com>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-7-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:09:05 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 987801C001C
X-Stat-Signature: yapst5du1objx33e5o7imi4tod9e4h8o
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797613748-75859
X-HE-Meta: U2FsdGVkX1/YpmJpd8X6ifijp5N/gWBnz6rp3+uzEZKcQc6VJOYQsqXcAxkstPcpDYSYExNBqr4UkmILj6fUDWxfFGXTZ/Kc5Yjz148jhFjPb/RuRX/eVINbPEMYki8OL/nExNVemRN1+RpmYBgdSLZ/4Hc4v0XXOAmLVngYL9OWczm9g7QpMuDglW94tJOftr8TT1Af3a+IHVO2BK2ztEzU0H6A5PXTC1Oe7vnHjHFCDOr+XilBomc37CQ4Mn+bjaSnGjuWHZueFM77td9EG1i0ugbD+ntv9A7itd/wzP1AuijEDJ9JC9IZJVOBHv7U3m1IHOb9KFy7Kjl1gI8BJWJLNucgz21lfl8M/UJYHfeUjJGDSrpF4Re2pxe/Il5t6VY6ar7i2V0JZ15Wln86l5F43JuWHsW4CYfDS2LmUovyDREghNifixxoOPlezK8EQk5eo2fr0v888CZ7lVJppQf+92Gdf56+GSYD6/mVPbIzitQJSpkP44lE+OY93g0/4Zw+EEqqXQPXorSK6Z1bKYTCdEpUjDvDEBpG9NsgiynAEzYFQc7JI1w8cJa6D8RBn6MgHlpBykoRcujbkIw3S06UNrA4oim7uIj36v7A+44CpjsatzpUn1XBUkn1L+kjp/IVwyqGkkzVot6dPzGVyB9paUOHORoD8qaByYyz6OlTB9DVLvoARwSB/lGJg5z6g1Bxirn1h0hrCrEyKwRHFsJJBxSV4iXzhaDYAY4UE/xe9aTzfHxMlDgMu8/TcF0IiQd6tD9YrwqXmkbZ54XaewYPVB4gWJH9QTPYz7PjWZvbLCrUIor232XRcaxzLuVr9AzfYw0IXJO3/LKG5r0VdTF6zEqLSUOisWPDH3vN0vv4bbGumg8Bzcd0yJnagO+jRycHfbQLxei+pXcjYICn6ovAMgOkA1ozVOuPCzS3zGOrG/Q0/J2Av+SKV6ZUzR4iEJLP04DOkH/E+3PaAM+
 RQSJxbs6
 QgBz8osRA+s4upohL9UfQpDVu+2ZEfzrj56oeMZDbxtXqbExxoOIGeR9VqcICgpi9GMIcG1lNuGEji2TbbTy62iFGyMVCgArqCmisPKQIVkqD4LXHqhOd3S32F81fdSUTI2RH7ztvineEszgCwkzq8vCi8InenqRylr3YBwqVG+tD2dmvKT9tN7+NEX3fNLT7VwNfaW9GOr3WM59vAq3BN62AgKNcZfdzLF8Nrly8fzC6LRrR2iuUIOReDui1Yjq1XS28S/smdHQBrxYo+IPo5Mu+wBpg07KecchrV5M5MxbLpsadDj/F4W1uInxH2cbJbHVgucJFJ3Hp3Oc/PRZARnPXA2D07Bp2ckXBY2XFl0wmUpmhp87Yt4DdcHy05HPNMQt/j7YnVpJkbJBSZrX7BLLp9h3Epet33Ys03GTvnX9buMl3Tg/DEayGMQTEZBdMidvCNFJnxJVx1HqqFoei79EdRTfkXLD5GlOgFY0ObKoXSMfVBC9BCzldsKe5LOQb8mGn1ZP4vJbDrwuNIrbGGC3Kya4W0W/5BXeDggTLIALZR3umnxOzQjhIeZjKPQa3+fW+fpBOP+0vfxjgnZMH0mR7+KMTOz+ebyHV2Wq2D+BVp9x93cawlvTXBLnWalydNkhVSldJ6Z5FsMZdLPzrScIgxkh2cuv8XoyHjAumeHs3+W+fzBmXqnhUsHal/TytzekinCEHP1g3PSpnB1vOMxtj8jMvFos7ri7n5+WPkPUJl7vhx5fEsGp3GJr0kjDpCxI4kV4iF66d5myjDJNq0O6m0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] locking/rwsem: missing read barrier before task_holds_rwsem() in
  KUnit test
--

commit aabc76f87e9088e92259f44cb7746d91c1a6c8dc
Author: Peng Huang <penghuang@google.com>

locking/rwsem: Add KUnit tests for scheduler priority boost

This commit adds a KUnit test suite covering rw_semaphore per-task hold
tracking, waiter priority packing in sem->count, and scheduler priority
boosting of contended holders, along with an opt-in fastpath benchmark.

> diff --git a/kernel/locking/rwsem_sched_boost_test.c b/kernel/locking/rws=
em_sched_boost_test.c
> new file mode 100644
> index 0000000000000..4fdb885c4c64a
> --- /dev/null
> +++ b/kernel/locking/rwsem_sched_boost_test.c

[ ... ]

> +static void test_queued_reader_slot(struct kunit *test)
> +{

[ ... ]

> +	get_task_struct(tt);
> +	wake_up_process(tt);
> +	wait_for_completion(&top.ready);
> +	KUNIT_EXPECT_TRUE(test, wait_for_waiter_prio(&sem, NICE_TO_PRIO(-10),
> +						     500));
> +	KUNIT_EXPECT_TRUE(test, task_holds_rwsem(lt, &sem));
> +	KUNIT_EXPECT_TRUE(test, task_holds_rwsem(tt, &sem));

[Severity: Low]
Is a read memory barrier missing between wait_for_waiter_prio() and
task_holds_rwsem(tt, &sem)?

In rwsem_down_read_slowpath(), tt records sem in held[] via
rwsem_boost_track() and then publishes its priority into sem->count with
atomic_long_add_return().  On the test thread, wait_for_waiter_prio() reads
sem->count via a relaxed atomic_long_read() in rwsem_top_waiter_prio(), and
task_holds_rwsem() reads tt->rwsem_boost.held[] with relaxed READ_ONCE().

CPU0 (test thread)                CPU1 (tt: rwsem_down_read_slowpath)
                                  rwsem_boost_track(sem)
                                    WRITE_ONCE(held[i], sem)
                                  atomic_long_add_return(..., &sem->count)
wait_for_waiter_prio(&sem, ...)
  atomic_long_read(&sem->count)
task_holds_rwsem(tt, &sem)
  READ_ONCE(tt->rwsem_boost.held[i])  <-- can still read NULL

If wait_for_waiter_prio() succeeds on its first poll iteration without
sleeping, only a control dependency separates the two loads.  On weakly
ordered SMP architectures, that does not order load-to-load operations, so
KUNIT_EXPECT_TRUE(test, task_holds_rwsem(tt, &sem)) can fail spuriously.
Adding smp_rmb() after wait_for_waiter_prio() would pair with the full
barrier in atomic_long_add_return().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170850.3003=
141-1-penghuang@google.com?part=3D6

