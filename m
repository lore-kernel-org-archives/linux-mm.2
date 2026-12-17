Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB821606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELrR/ZtQ
Received: by kanga.kvack.org (Postfix)
	id E63236B00EF; Wed, 16 Dec 2026 22:16:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E138C6B05B3; Wed, 16 Dec 2026 22:16:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D28F16B05B4; Wed, 16 Dec 2026 22:16:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 948C76B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:16:08 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 08A561201BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:16:08 +0000 (UTC)
X-FDA: 85552011216.16.7ED34DB
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	by imf05.hostedemail.com (Postfix) with ESMTP id 374A510000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:16:06 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ELrR/ZtQ";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf05.hostedemail.com: domain of liusamera@gmail.com designates 209.85.208.48 as permitted sender) smtp.mailfrom=liusamera@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797477366;
	b=KS0lpZO8uso8nUzdrB1yQeYE0O27sDSkglCYxwVCLrIOCmL42j5VDLHROduf7AyDKbQA6R
	ZdKaOgOvtIO1xDL0665h2JCxx93R/veKqRRV4jZopElzW3A3hG0a1z4nzC6UkKXD1xyQmn
	YE+ppyifEWP1PM0jwNB/AxdBSsRkOq4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797477366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
	b=t0O8Yq0j+9J9acwFrLde6/j2MwjBbcxDgBCHj4zu7IYRpug+GGHuZ2s3OAXEniRhP2/nQG
	NjgqT3yKMm6EZ45K4nk2oJxKP+MgkCjOMtKchIQH40z4GzvGLmNfpRbILsdsY2yoQhAT+o
	RDQ5TH4XyyvyOpgQi/ws+5fNzfQG65M=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ELrR/ZtQ";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf05.hostedemail.com: domain of liusamera@gmail.com designates 209.85.208.48 as permitted sender) smtp.mailfrom=liusamera@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so242359a12.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477365; cv=none;
        d=google.com; s=arc-20260327;
        b=dqje5aELDHnosjS5DkrVx5mhKwerEUNHswOxaZ9SeeX/99pAU+VEE0R4LicMmfuFCz
         RwOamFKwMh3/s6KHIygq2+MOzSIsJWKGo+kvoiBaVsTL81rrboySHLJRneiCMxte9BA6
         OlTJcdUJHP89jC0l9aMEf0gz4Q2+YaVACWBdQdFeHpYKOhnvvupZjXqx7MAnkJ40Vv67
         VjNKRMXG/55g8jUUljfGnVv1wZIA7ZwA7PzHYubm8TQ9ZyTYLAJdMWR479/8CoPvb0mS
         V5GAD59wH2lti2bL3RzXVBU0+GG6rCJonDEumvSaasgDmWRFNOwdAYK1/AAHNYLHBAQl
         KsuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        fh=2BJlea0jBjJGhqKgDjShPQsqC3a7DTMeP+fGqkJRt9U=;
        b=TI/+zgfqgBpUuzxw0wx+TfaySbJIsDE0anzury9fI5Kl7u4iV0AjiEYZfooCuSWQk4
         7dV6PPvqKuM+35oG5mH4WAsokDWAZ1MSzMmwUZoXoZ8FrCwgD1BKkDBt2WOFhi/tbVAv
         Ydy3K5kheg+STeVErT4m5hZgndPyafjaGbj5Gjkfk35aRmDH32JSIGe9efyTkp0V2IOc
         GPm6LxKaF14OfBGnEXISTtl6dUgIel5xldtIwh6c3k0+1Hfl1Eda4U99h1NmtZHlp5Q0
         5p/gcajQr/42XO+ZG4aL9pVbIdm6VZRJGMOsQueearW84i4qGw+6qePPsQEC4oXcERQX
         721g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477365; x=1798082165; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        b=ELrR/ZtQ3pxqsngLuQBIu30eSxb3gVN8lgH/O4WpVhxX/1xemcjtNoGKcs2mZObmI5
         dP0yuB/nm6mmInPJ/aAEezKBTnRf/sFZTEGnp+zXr4+BKOier69yBUGWCmI0gmJV0yUj
         yKbC+66Cd4XmTr7lQZQPc6WrKfASE05I2YQjM5RCAndEQEQW9K4ta7afnrYjIrLpYBQe
         tN9ZL4QTqRroUcLaJxX5rVxK1fyxTtzym/A0O70QJGThnh4srSNvo4pG+jmJ5ub1UBSF
         5KXJcklx/RGB7//lc8RQ1W6Jfp/LNIGvWjQ1k5+LWlgBANEqo9VvIZPsCNnDULkGmdrZ
         YFxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477365; x=1798082165;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        b=kwOZtRd7pURSMZtjNIuzxQCICDt83xjNewxL17Q0O3XDi2EPvgn+bskBPc+EwmQRhi
         CojCO/awYjIcMzpcNfnd8XeGHS96d+rmY3TvQO2EOq+C6spmaIb/f5IptxEjEp7VvI5X
         q9GwgiZ56kJ8QyL4vJsG99u5LhvijvRMvVQx8RhLZqQw04M37GjpP7wlLX+EgZMeLWKh
         aTp7c0aYhpGIepAoPrD4NQsWyEXab2bBjvRSCF695ppeJfQosE0csBiQ32GDwBSQwNNZ
         ellQo9c/zsydzAh5uPeMER4Gm3nurRMPMyAdpm+yQOE0AuIJ0YLsqctaqegBtV+0n17K
         1vHQ==
X-Forwarded-Encrypted: i=1; AL+hErEbPliE0W7KufUE7Cx9qpQNSpRdr3fCKK49aDbY6G2t9wL+ra8n8Qoy9D3j+wPSm1b3VK66YW7C7w==@kvack.org
X-Gm-Message-State: AB4q+uFn97C8cNmhXibS2BBegncYyKt8KulElkIWas/MYvHaPjiWbGE0
	hWi+5mQ/aqkizE/KQcq+tN+0pnczJdCX5KDkkQouRj4Xc5XGYk90wHrXuFQ76ayKQzonXjKj+TL
	sEVMt7YXsCkffCFTsEOtpFNJtpK+dHjY=
X-Gm-Gg: AZFdTZew6DejtLe2Xu2Cdn/mqFoNOfUuFjMlszPzogKbVWHGmZ0DhLA7HGZQxb3eFAi
	HjeIQNYAFSkl9DDLyWphfZK70MfvWBuGUx0ogTGKOzpfu2AowaMdbr5rgI0F1TT5blRCNUNucp8
	Jfj9eBEi8c75SIaq9IGyffblrzQVg2KbsAHM8I/TXcb6unPK73NOcDTbgoRTmIoljcWILN5YIml
	PoKWWZp1Sjb8WAU5Bq4Qhcp95CPfzgr9q5jk+aPHYBrXJn+Iy2oX6MpDSnbix4gWJoOnU5jU0ab
	vUU+c92qSR1+dOWyZnbmpzK7Gjw8wxi5pXj2RnG4Q2I+uITUKC92nsEvfjarBrzJGtCggB4cOvS
	pXGHbEEgp5cieWGwtYOaZWgzPosWED8rXeBd8He+Ts+XdYiD5USF4pOYCQYGzMr5zGKfu/GtM/F
	StvFjY
X-Received: by 2002:a05:6402:450b:b0:6bd:78a:2f21 with SMTP id
 4fb4d7f45d1cf-6cb34d8fcb2mr293340a12.8.1797477364571; Wed, 16 Dec 2026
 19:16:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: samera liu <liusamera@gmail.com>
Date: Thu, 17 Dec 2026 11:15:52 +0800
X-Gm-Features: Aa3M54oivVu1hYjRgqe9Uw3NsSuKOE_JaQPgihCfSA_ozlcO5xgX_Wd1tO73PWs
Message-ID: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
Subject: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: david@kernel.org, peterz@infradead.org
Cc: mgorman@suse.de, ying.huang@linux.alibaba.com, sj@kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 374A510000B
X-Rspamd-Server: rspam03
X-Stat-Signature: tdzco6qaxkwa1ds8t7yjnqmz1tdi1qx9
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797477366-951469
X-HE-Meta: U2FsdGVkX1/T6cFzWCGo8mnZvTrwoGz08UI2XfVUqr7pKvDVvZMMPBC/uwO/pU12zioPERp1a64Dxj2SON/hO0gfzdQa16c/V5QIfBuwLukUKh6enXE+11+IEdNJzBb1YN4zaZXwQ4AFsfTiNyG9oh1V+s1NRAnsxEeUHWWDqrc1JPU2zvYP42QYZMMYmSUa11QXFV5pldXnQ2WwytcB8AiJUkpcccgINlCSA88KMr+dSOJFCRY9EevTrq9gRdmWh4ICKxWJcdktF6jsqRoX9O6c2OESr1UcLvWpBWNGmUmG4+l70TksIzBLcWU4SUn/0QYtrelqlOfr67fWsmfLXATUleEWotCKjybepgSZN33mr51PfhLGL/pL1qka1t0S7HNexeodCfiQAxxSGi+9ztKlkqGaNk+oW79m1nIwjawHGcEUIRTNGz/9w0XkOP3P4RvsU+YDldS93xnQKFx/m3IoKJudmuG/UoS78ctBDFClb3iWdis0fVHExx7iJoNt73QZG380wSk1GtglyThk4KYx4naWEPz5SBEJIYKyh7iF3wwLqTyJBaZGf4FVbsLP+V3u2hW7Yusk+sY5J7T7YPhPW9m86GQjLQ7pyV/dN/xZKVTRBmjfjFbFbUvWcX4XmWxUKmX5FL8u5zPF1+Z9+zTN362R2ygVV5050G+NJSCoM6HvWTkLRmoLPnyly/WJj12c/aunyuRE3c+/Ny9u+jqiCQuuRhqWFbIYPVd1MnM9nV2rOuq5daIgZTmH8LMUgDwQEQbA/VIjpN8XG8ILAAYlPfwh0vQiNEoOW3GV9kwKv2naEuQ0r3+Jn7LJEyrsIK0/hU3r7iN670e+lsroE5kd5P0BxUfEhjCZ5g1z7KgJ5rwWjB2vQbjKfUYvrQ9cmUOmuArsI81n208AIbNhJa1xPpcqBnPUrh8nm9TqpIJdPQQrbzNQ5hmGXrQagnqURy3eahZ4lhX5LmqJQ+w
 3GZGJPgX
 PCwEj9VxO+a1eSYaU6QSjvZuhuE5uyRw83R381QqIZzAWLuos/9MaFnlU0cqAtjXYZJT3IfK2o7/vpaef2R0KinEMcuGC8AXiuyD6a89cABhBWqrGeFaefB8ijMoFvONoyu4YoHTTa9O5G/qXxJhblCbXBTOFTIIu/6nKdUVMSs8UvZilmKJvW5jW3pvS66HfmFbMrCIfEfDNCUxcMJcgsH+7GAc+6gI1t03RqFF1Evv1jk/YuDHlcfYMgPfqedY8pKP3fkaFe84IuLtkUQSr/Qks1FTdPKD0ZasIenjAw3u7OZvuAieVt2GNL00lnsX5UPMwDtvu+lrMsAlNAYdhygnuP2MsPpfFHM6CX81bgjCO3DF84FRXkjePwSkieSTqscgqnqoyAcJPTKhHsiV6eEsHCsy7vaYW7DCjh4hLS1OmBcWh09R1eukvmegul9sgAEIcmFxEGUTIjmFrV1LQLnZDUUnd3nrG7GywH3ytF6SieWpvqWlEtlNZqEd5FDC7pf1u2KAVv30lRFjlw6xOWURy5yjP7PyQcgHekgCySEEkQN93pNmfBPoc1m+vkfIjwgFM5qic10HTsgcQH7kYUCzP/O/w/NYcFAXt3EJpoPvLjXYM9xb7B64NC9bMK9T6E20bsYUKOsT2hK4qX0/G4wBt+HZ7wznsWKU/6Gz7DiGSR31lEe+h3lXruDPl92zsHZygzK5k43X4wsAbFfWAQ046Lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We hit a general protection fault in task_numa_group() on an x86-64 KVM
host running a vendor kernel based on Linux 6.6. We had changed
kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
kernel includes a downstream implementation of DAMOS migration.

Selected lines from the oops follow. Timestamps are omitted.

    general protection fault, probably for non-canonical address
    0xf4a60000f1ae: 0000 [#1] SMP NOPTI
    CPU: 24 PID: 348683 Comm: CPU 2/KVM Kdump: loaded
    Tainted: G           OE
    6.6.0-145.1.24.161.sfc.7.0.3.0068.sf6.x86_64 #27
    RIP: 0010:task_numa_group+0x50/0x2b0
    Code: ... 48 8b 80 08 0a 00 00 <33> 98 20 0a 00 00 81 e3 ff 00 00 00 ...
    RAX: 0000f4a60000e78e RBX: 00000000001454bc
    RSI: 00000000001454bc RBP: 0000000000001454
    Call Trace:
     <TASK>
     task_numa_fault+0x1de/0x310
     do_numa_page+0x2ad/0x490
     __handle_mm_fault+0x2ec/0x810
     handle_mm_fault+0x1ae/0x350
     __get_user_pages+0x16c/0x500
     get_user_pages_unlocked+0xe0/0x330
     hva_to_pfn_slow+0x64/0x140 [kvm]
     hva_to_pfn+0x87/0x2a0 [kvm]
     __kvm_faultin_pfn+0x79/0x2a0 [kvm]
     kvm_faultin_pfn+0x24/0x1b0 [kvm]
     kvm_tdp_page_fault+0x11e/0x180 [kvm]
     kvm_mmu_page_fault+0x24f/0x300 [kvm]
     vcpu_enter_guest.constprop.0+0x723/0xdd0 [kvm]
     ? kvm_apic_local_deliver+0x73/0xb0 [kvm]
     vcpu_run+0x6b/0x3c0 [kvm]
     kvm_arch_vcpu_ioctl_run+0xd8/0x3c0 [kvm]
     kvm_vcpu_ioctl+0x21e/0x640 [kvm]
     __se_sys_ioctl+0x88/0xc0
     do_syscall_64+0x55/0x100
     entry_SYSCALL_64_after_hwframe+0x78/0xe2

The faulting instruction at +0x50 is xor 0xa20(%rax),%ebx. The read
address, RAX + 0xa20 = 0xf4a60000f1ae, matches the reported address.
This is consistent with the PID check after loading cpu_rq(cpu)->curr.

Using the cpupid layout from the crash analysis, (0x1454bc >> 8) &
0x1fff gives 0x1454 (5204). This matches RBP, the index used in the
preceding lookup. CPU 24 was executing the code.

Could a slow-tier access timestamp survive a move to a top-tier node
after the mode change?

A review of mainline at db76e4b3b62c shows how this might happen.

  - folio_migrate_flags() in mm/migrate.c resets cpupid on a tier
    crossing only if NUMA_BALANCING_MEMORY_TIERING is still set at
    migration time.

  - DAMOS can call migrate_pages() independently of
    should_numa_migrate_memory(). A slow-tier folio could therefore move
    before normal NUMA balancing replaces its timestamp.

  - task_numa_fault() in kernel/sched/fair.c only checks cpupid_valid()
    for a non-top-tier mem_node. A later hint fault on DRAM could pass
    the stale value to task_numa_group().

We have no per-folio trace linking the faulting page to DAMOS and have
not confirmed mem_node at the fault. The migration sequence above is a
hypothesis. We have not reproduced the crash on an unmodified upstream
kernel or tested an upstream fix.

Would it make sense to clear cpupid on slow-to-fast migrations even when
tiering is currently off? Is there another path that should already
invalidate the timestamp before the scheduler uses it?

A related discussion about the cpupid check is at

https://lore.kernel.org/lkml/20260320092251.1290207-1-donettom@linux.ibm.com/

OpenAI Codex assisted with the source comparison and drafting this
report.

Thanks!

