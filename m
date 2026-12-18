Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49A07606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 14:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evXXFuwy
Received: by kanga.kvack.org (Postfix)
	id 544CC6B05C2; Fri, 18 Dec 2026 09:23:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F5296B05C3; Fri, 18 Dec 2026 09:23:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E3C16B05C4; Fri, 18 Dec 2026 09:23:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CBDFF6B05C2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:23:17 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 53C06120778
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:17 +0000 (UTC)
X-FDA: 85557321234.23.171D2BE
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf15.hostedemail.com (Postfix) with ESMTP id 5DA76A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:15 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=evXXFuwy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797603795;
	b=bXg482eeZ1AILhnZIwyNfqcc93XEhZXtb1/lUbovoRieAMD2ONOfcM2qOSr174XT1KNzsw
	8UoHuFGAEsqcVY07vApHxY1jXlIdAzKa9WFq8uOb0MAWMOCiXoZcJ6LE62VpY9JF2a0e5R
	h6iSZLDSublepNNmA7YQAwQqJy8ugNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797603795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
	b=Z6x2sT92YcZFnnMLwqfUbJc/0V5IPmTuzRnlNNDpqYFv4O0KMNBWJO3Y0CGBLXIXlL+rgH
	vCzOhIODGKzFwY+9Tmp3XjQYJuPV7E/bc5T4KUFWVG1FmdTQTXMZrMY3t/ejWIC5eFXXMp
	imQYAy6AFHpxhSfn4FEUuhDckAEm0AI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=evXXFuwy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso15220905e9.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603793; x=1798208593; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
        b=evXXFuwy9BK2NUaQ1beVP6LgjaDNBNgapnSgnYUL3jZ5CJQ0xs1vTqQRCjxA2XRAiK
         8DCEXdPkSK9nIpy+a2j10duU3n7UnO6aiM3cLiiwW036SdvSes6ga7eL4EXyaDOtVK5/
         OE8019II7PD3Vi7uproR/u45aqa7aGdRMfQVysUWJLbaq3P1yunOKr7dY3Nduo6YY9Vs
         +V6VZMNSo3yuRqDVKEyMIuEOOGkk9B0jkqaYFdj722RUt9+SEPjyd14Pab/pHRvvBZZc
         7VAKc6iKWGrPLnQwMwymwKLX78Wqqsfe87JjhFbFLCk3hy12BVboCS4LNou5X2Aq3BR7
         YOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603793; x=1798208593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
        b=XgkE4HoH9s3prhieMYDzGIA9bJ2YULc0easkunrd0kz2RvEOsf4LELfLAKG7jXQaTy
         bkGvr70zV+hQHUfT4H7GtPRMYgUYe1pWlHhES8gsXnNzrgHE6V0dLKVL1FjHUMTwvxu0
         +INtseFZJpDOolmlFDVawHMpgWO8fNEUYjFGS3lE83DLsEdh04T6DIRmWuNSdfnBdMU4
         4IMnAXPd0NUs9+Sc6JDLO9CHRWCKWt47ltD37aXQIhchRTcYqgIvwqB/Lb3Ada/Q6kkt
         uBYXEHbF0/1eZSPcb6hoGAO8W+sHLeilJbJzMPG42kSZtjCRRY/BGOb2ryXx54xzGq1M
         rSZg==
X-Forwarded-Encrypted: i=1; AL+hErEH3G1Hjwi25YYaxa+k9vDP6qlCOE1UBJ1XjOk0mloCieVGt4pGfpHqWJm7KYx7OUjjBj6Dg52Qqg==@kvack.org
X-Gm-Message-State: AB4q+uGIGZvL1Sdf/A7Er/zyQDfPPCrlhE3LX8kfxOELdrUk6NSeQZwM
	MLA7SHh49cW0ZaZ4QekuOytB9lSUcFUMrKRyiki9MEsYEkEer5XzSpVw
X-Gm-Gg: AZFdTZf5n5BKYRTuNSKSglgd8+CHFpJH4fa5cp+F3IblDkDpST8hFp43kee7hfKSxS3
	CeMwuTRgJZJ0pndhWm9bZU67AsyxAkUKfCekTGx2dXuCK6sin5SeACSkXjN/VuVfKgubMrhC+Ma
	CBjlBeKeqrMqO/XOvxPnamf445a2RSbRcKIG6yFrJvzITxr6z6T4L8kpBDrv4UtLVqovrEuSW7X
	ID0hDmmkB2jCxKyBYUl1BGFa84aerHMRr6JFBtBkYfRw6ifrw3zwWUdLcED5eQLOn6sDlwp/MEv
	7RNMvsNzrM/13mpZ+yvYkPyTbdtWuGAPIWwaqU3wkCxBYZxr9+l6Mm98nbRJQuL+k7mRSpAtSmw
	vjxZinvpArN3I05ejmNdZW6RiNt4L6Ml6aK7eoc7HZwZ6Dvm7OZ7mJWwPNGg9VhdSG7zfdSvd+4
	nVHDK8h6RZzHlNWlRvqh1KQwK8EMkieaFF9THuV7IYD/Qhrkzc6AJYvMw0vIe1tvx0BC5Z0RrKs
	CPEITUkf2Eb2uEMQDflUpJBULwV5NSpkUpz+CtzEaJ5n+1RqWQM9rWuJUwC+KEwkIhmzqt1R4NZ
	ONDpAzKzoLIWOks1wlALC1SHfOvn3jzQu3ulE02EfDDHqTqn34WBkmPve5EDlDDY92qVR4/rW+x
	sv6wEhXwEaOE=
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr82166655e9.10.1797603792617;
        Fri, 18 Dec 2026 06:23:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm21396309f8f.36.2026.12.18.06.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:23:12 -0800 (PST)
Date: Fri, 18 Dec 2026 14:23:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel test robot <yi1.lai@intel.com>, oe-lkp@lists.linux.dev,
 lkp@intel.com, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, jmaloy@redhat.com, tung.quang.nguyen@est.tech,
 netdev@vger.kernel.org
Subject: Re: [linux-next:master] [mm, slab] 191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
Message-ID: <20261218142310.25232d13@pumpkin>
In-Reply-To: <b2074084-45d1-470f-97c3-57782004988a@kernel.org>
References: <20261218025554.18de83d6-lkp@intel.com>
	<b2074084-45d1-470f-97c3-57782004988a@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 4dms1xxsk63dh4h7dhxx37btoee87xbp
X-Rspamd-Queue-Id: 5DA76A000B
X-HE-Tag: 1797603795-477396
X-HE-Meta: U2FsdGVkX18UDoKZircgJAa9Px87pzFljtPhwP+XttUduMJ2TpOGACWqZhxxfwkCMcs01R/9Gsx78hQylsUznHMxjDN1d38lFWjzXTbLA4uCCoG8EEQ0YjbyCHLjM0VlWIByIplvU8QXCKcNrhveRlJA7GnHKNfEsWXlBn8EzyLq+mz53/xGbRcg14ltJDu/qhptqKiBG3h5AucBOvZAJWkG80dzMBuzQyobTK+YgwrBmqXcm3h4D6cHye/QUHftv2WvT/uW+8dCKmqgFqmbaHEGQ6JqN7MOJgaZ5zAIIMF/fnXwSFMWaieX7cYucvtiSMC7fLD6SiFHSH+nfgZI21WHYrn6Nx2ws0gV8HSKBSfEpt1SsXbce6ov4FpY/ySPKFbMQUtXCQg9eG4O6GLu3WYmnc/OQnwH/BtsY96eRejyKIfuYFQnMLeFT8tqZ26CWpWmJztkxyIAeveHmIVWsPAqGYNdIA+kYdD7/f8Lbo1cusr47zdW/lEc1sZe0Be7SFpll5r0wnIPh8aAVwt5pf+0xz3DVPTdth+Q1Oz0ocGy9w+z0ZF+ORWdryrr5r53BevsnRE4dU/mf6tko4NDYNiU48S8Knf7L5kngpEFrRiBYDSuPjz9w9Aon6uEDJjq0xjltaJ3nnOP/nmVfY/iJLoKlnYeJJH6oYFxqylddbMXSp0uECjZXdfG1RNuOGtUKln7KfAri7wlQtn8hZSLlCyl8ZrFeevo5eVvmLmBtqP3Bfg13JIFh3hEtcmxQBn5Gpk4wOBzuXHarEAyRkjbd2PwR3r8jNOGQ636RjtoBWO5sy+FWKC6iWA/jQnI98qCHTA8O14vqr73qNkX6cpVsgZwlX7vPv651rRdZgSxpMEAmO384QhLUdYb/sYfYs4OiON8UQ09rVEjbdKUwogfxLAVszmnOO9vAXx98Za46Be1sApgBtpoTlMFFdOaSlZ7+UTSSlu+exF0glG8TYa
 42qoPtfi
 yKmS3KIzZ04sZ2olem3fW5CtzXndYhC2rSdxNwm7N0nC8EWg2mBISD6eXMO2QAOg+lBH4quXYx/PlzasHyBOH1+hHuD2fOi2JK52q0Rz4KONAXP77awm5WP+k8G/FxHv9YlW5iEKLemx1FYqizihgvOtous8rbWwsFOowKvTxFT1oDQJbuWVs1YIQQObL6YxyMpilKB3Xh6wyDMIfc2nbGmU23c9W1ib7Kmwyht201UrYh5miwFRVLYQ+VdTmF46q20gjOIE6ePukuYlpJ9L9ih9K8zOmh5U/QqQG41KQEnUBO8Cmg024F9QQgecxta/jtmzxK9RsH0fQNp3Gs+s/x9lcDpVpklxI9xyc7dR1jm60REBIMKxd0PrGE5FPDymVSZpUSBnVp3WGxhsnqKSfBYnvhreWmYvdAoO5ymoqoaVe6Ch70a0GQOjZWc4VGOU6JpfCloXPVODayTclQoRnx1Y6KJjqlyXAJTZBozDYK0AKg8CIlTBMU8HnT7DzOWqnEBeoybW9Mmr2nKa0Xz0ord5tLQbz8Pwn1dRAnT6EbAV343XATHLgTJoHIWvpVhHhLaw6lbEdcn1hjq70RT2Rdcwi9zj1j3tZZFNbHHZsyp8cKPGHhCpKavdbmL5qgfXcV8teIzN8uu7gCGa+kgRm9FUpxot0r1jhNihlYReFEpscvqYnvd1DvbkvAa7Z6havSoe0YkC2eXNgs2Fe2M3QBpqR0L5xPLsnvrwm/itPbF/v/rzMIN6gFrHrCSbufmiR2ReHVVy6FyEL12DS+2x9ApkrV2DRj1pn4nYa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:16:41 +0100
"Vlastimil Babka (SUSE)" <vbabka@kernel.org> wrote:

> On 12/18/26 03:21, kernel test robot wrote:
> > 
> > 
> > Hello,
> > 
> > kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:
> > 
> > commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master  
> 
> That commit unblocks CONFIG_KASAN when CONFIG_SLUB_TINY is enabled so that's
> why it's flagged, there can be no KASAN report before it. But I doubt the
> error below is also caused by CONFIG_SLUB_TINY and not something in tipc itself.

It doesn't make sense either.
Something is awry.

Line 247 in the sources I have is inside __compiletime_strlen() within
sized_strcpy() and probably for the strscpy(l->name, tipc_bclink_name).

But tipc_bclink_name is extern char[], the actual definition is [15] so
+1f/40 makes no sense at all.
Not only that, but __compiletime_strlen() isn't supposed to generate
any code.

The only way it can make sense is if:
- __builtin_object_size(tipc_bclink_name) returned 0x20 (instead of unknown).
- The compiler incorrectly generated code for __builtin_constant_p(tipc_bclink_name[31]).
- KASAN decided that that address was unwritten - does it add guards to every
  global char []?.
- The size of the item guessed from the symbol table is wrong.  

It has to be said that tipc_bclink_name ought to be a #define.
But that isn't really relevant to what has happened here.

It might be necessary to see what the compiler did by looking at the object
file net/tipc/link.o.
Although KASAN makes the files pretty unreadable.

David

> 
> > 
> > [test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]
> > 
> > in testcase: boot
> > 
> > config: x86_64-randconfig-2000-20261215
> > compiler: clang-23
> > test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G
> > 
> > (please refer to attached dmesg/kmsg for entire log/backtrace)
> > 
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <yi1.lai@intel.com>
> > | Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com
> > 
> > 
> > [   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
> > [   17.549238][    T1]
> > [   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
> > [   17.549238][    T1] Tainted: [T]=RANDSTRUCT
> > [   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > [   17.549238][    T1] Call Trace:
> > [   17.549238][    T1]  <TASK>
> > [   17.549238][    T1]  __dump_stack (dump_stack.c:94)
> > [   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
> > [   17.549238][    T1]  print_address_description (kasan/report.c:378)
> > [   17.549238][    T1]  print_report (kasan/report.c:482)
> > [   17.549238][    T1]  kasan_report (kasan/report.c:595)
> > [   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
> > [   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
> > [   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
> > [   17.549238][    T1]  ops_init (core/net_namespace.c:137)
> > [   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
> > [   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
> > [   17.549238][    T1]  tipc_init (tipc/core.c:160)
> > [   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
> > [   17.549238][    T1]  do_one_initcall (main.c:1419)
> > [   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
> > [   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> > [   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
> > [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> > [   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
> > [   17.549238][    T1]  ? next_arg (cmdline.c:294)
> > [   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
> > [   17.549238][    T1]  ? parse_args (params.c:153)
> > [   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
> > [   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
> > [   17.549238][    T1]  do_initcalls (main.c:1497)
> > [   17.549238][    T1]  do_basic_setup (main.c:1517)
> > [   17.549238][    T1]  kernel_init_freeable (main.c:1732)
> > [   17.549238][    T1]  ? rest_init (main.c:?)
> > [   17.549238][    T1]  kernel_init (main.c:1622)
> > [   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
> > [   17.549238][    T1]  ? rest_init (main.c:?)
> > [   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> > [   17.549238][    T1]  </TASK>
> > [   17.549238][    T1]
> > [   17.549238][    T1] The buggy address belongs to the variable:
> > [   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
> > [   17.549238][    T1]
> > [   17.549238][    T1] The buggy address belongs to the physical page:
> > [   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
> > [   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
> > [   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
> > [   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> > [   17.549238][    T1] page dumped because: kasan: bad access detected
> > [   17.549238][    T1]
> > [   17.549238][    T1] Memory state around the buggy address:
> > [   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
> > [   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
> > [   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
> > [   17.549238][    T1]                             ^
> > [   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
> > [   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
> > [   17.549238][    T1] ==================================================================
> > [   17.904091][    T1] Disabling lock debugging due to kernel taint
> > [   17.908480][    T1] NET: Registered PF_TIPC protocol family
> > [   17.912932][    T1] tipc: Started in single node mode
> > [   17.916802][    T1] 9pnet: Installing 9P2000 support
> > [   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
> > [   17.927872][    T1] Key type dns_resolver registered
> > [   17.931604][    T1] Key type ceph registered
> > [   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
> > [   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
> > [   17.947813][    T1] openvswitch: Open vSwitch switching datapath
> > [   17.953091][    T1] NET: Registered PF_VSOCK protocol family
> > [   17.957437][    T1] mpls_gso: MPLS GSO support
> > [   17.962939][    T1] microcode: Current revision: 0x00000001
> > [   17.967293][    T1] resctrl: No MBM correction factor available
> > [   17.971838][    T1] ... APIC ID:      00000000 (0)
> > [   17.972627][    T1] ... APIC VERSION: 00050014
> > [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
> > [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
> > [   17.972627][    T1]
> > [   17.996700][    T1] number of MP IRQ sources: 15.
> > [   18.000160][    T1] number of IO-APIC #0 registers: 24.
> > [   18.003518][    T1] testing the IO APIC.......................
> > [   18.007856][    T1] IO APIC #0......
> > [   18.010421][    T1] .... register #00: 00000000
> > [   18.013753][    T1] .......    : physical APIC id: 00
> > [   18.017426][    T1] .......    : Delivery Type: 0
> > [   18.020869][    T1] .......    : LTS          : 0
> > [   18.024227][    T1] .... register #01: 00170011
> > [   18.027169][    T1] .......     : max redirection entries: 17
> > [   18.031301][    T1] .......     : PRQ implemented: 0
> > [   18.034624][    T1] .......     : IO APIC version: 11
> > [   18.038697][    T1] .... register #02: 00000000
> > [   18.041686][    T1] .......     : arbitration: 00
> > 
> > 
> > The kernel config and materials to reproduce are available at:
> > https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com
> > 
> > 
> > --
> > 0-DAY CI Kernel Test Service
> > https://github.com/intel/lkp-tests/wiki
> >   
> 


