Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95600606A320
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 02:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqNMq8pw
Received: by kanga.kvack.org (Postfix)
	id 41B2A6B00EF; Sat, 26 Dec 2026 21:28:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CC306B05B0; Sat, 26 Dec 2026 21:28:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2945D6B05B2; Sat, 26 Dec 2026 21:28:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EE3796B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:28:21 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 67075A7EDD
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:28:21 +0000 (UTC)
X-FDA: 85588178802.04.D83C17D
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf13.hostedemail.com (Postfix) with ESMTP id 874E620008
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:28:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gqNMq8pw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of adityamerchant08@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798338499;
	b=Me+6/P/QrBHJnaf4gAApCHWZlh5LNbOfEcG71yDHYYdwt5WQc/a1MM+v8J1VLtLSDHSzWj
	CODWKzuuOULgK1Kj5TcAb4+SIRb7DuRDV2uZPCWTduFxoLt55DjLJm6kgT68QplSknZp9j
	fpG+SYiiqZuNpwbdMtVH/z5VELsOKos=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798338499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
	b=eNRBQdjTVRyNoCWkAjKwudFNB1QjF/d4iGHVbp354oCXjoxuW603s0z2RVGQ+0dYoPYEob
	vUMrSErfCUBmkjlrcrWLnQhYAye74TMPPDtJ4CI96TDBhhJ+7koIo7UBggNgR+8qN5etOK
	E6oXQK4G0/4268Vr7eRyYbZA2+smD0I=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gqNMq8pw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of adityamerchant08@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7245848eec.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338498; x=1798943298; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=gqNMq8pwwZ5uqSWCK8QRrPeY4uF79UYvBbRKhD5uJoLPi7NO+PhYJT6iSTAyC2Xmrn
         7+lXjjEr4loy/uqt2aryVta5fl7HwINn71/cczp+VkMvorXd5rr8M8aX0YBSCSMIiY36
         ZNHspC2QRrAAECq9aH44UpuM9HNxSTOS9bs5inNnBBXI0WI2RYjiUhTsHSSOtpgb4B2W
         WU/BwvZZFDLDerRu8IWncOT6i2j0lI643SdbeFplJfozHZDpJ7EjftOZXgC8kXKEwL+1
         o0k5eK6JVzqaECX1V1uZLDkZQ/G/tTT7f3LnVvdGYqS6N72kE2Ht+YzjcKR+CuMym4TY
         QFnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338498; x=1798943298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=diHOc3tfJHu+Xd612P4G5EKq/iMaf1Dws6CCg8DEkfEa7XhuWdXArAx4Srr4w6u7IT
         EfFPp54hdmICCV1lEMj6II/+Xtivdo0frxTmxwT9kdHqgkAyqLVUKJc2npkpzMzXqR5X
         t8aM9FFMzaA0Pf2EiEi+kuBiMMBr6Y+iVTxnhTmLQ0y/Y26UhvzblnQHTm55Mvvbsgw9
         vIKBqjtTXL5oNL7xHH/zGFBjBN3lEDmqaW0Gq1nEDnPyeQGHc2eOCKP2tFBBTeDeeYhy
         uulXxIVk29TGXnkyCSkQcXPKqTN6JWTL/s4ffbxERRSQMZ6R7MoxVWRSO+uBDubaRW3l
         C2jg==
X-Forwarded-Encrypted: i=1; AL+hErEyXD1wgFjVEBzmydTfajnMjjaUfRa9ssD9BLXQPtzGaN1wJ6tDq3oQ0QjviJZMNKVrwFp5VZEsTw==@kvack.org
X-Gm-Message-State: AB4q+uF7y4vfBmSdPZQ8JIyWmIXHzPhaDgwjfsPbnSWevhvMhAZYWsh5
	eVz7mUegmqqXb0rMa3jFKnrVN1ha8xLOxYYa4OgDR0ynIGOD9C5Ffp1LQxgwcwmM4Gk=
X-Gm-Gg: AZFdTZebUBx1K1/eTPrLc2c9bFTDuogaSxnvcgHpxqpYR+VxOcU6jTQmMeKbsH3p2aw
	PXFyeebENQkhgP/RBhHhy1VFChHXhDVG+SctFARAdhMMYQZa2w69HXMMd2C0mgpql9hsAEI5eJY
	lPsfPAgNsgpv3Wxo59Is0GXXyZMcrotWMtl+XmkLHupz9eXqitbr7yJ5qMSzta12gwCkS3QSMpL
	Kub2qLan9Q+jj1qXHWcEEQ/FvI0WqXB8tSK/IPvt1s2oAeHSebDL+usSxPmPWL0a9eKaRGLQcxz
	U5XEoE+ydgKJNUZ7JMBKnWRjJoMVfwFc2yZoHdBHJujk4aWZSKed7aKrzsId6erUyoNjWr9NT6i
	roqqeUvjirqj1qvcAUz3nlx7ufXy+sdFbsU4o7r1X55CALI7vITB5XYOlJMF/0muBlmVpqsb9Wp
	861UVf34ZFodlAc9hX6QSFUVJXToUszPDvnJmH4naA/SFlCwxwc5TcwJHzOgW+F4k9R7ssyuxMv
	i9wryG/d3mjNWw0h7J1GknUneyoHX/v8V58Ip84vQqPbrEO1qqJWuggf3TrvqqbG/gfyjWyyF5K
	u/6oflLryV0HuvmFTzYtQmkj8oO3d+eVIlRMkcTIzBEx124WfkRbfwU/GQZwcuQwocfa3nCpXRx
	Lkuf85ClvY5nt4Kx3iHpBQs0yqYK5cLGFaNP45LJtzVIhoT1jQSAnajiqf8NW1N/2XlBLSzyixL
	YKlNsX1zax06Oo3yUK
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr24214735eec.7.1798338498088;
        Sat, 26 Dec 2026 18:28:18 -0800 (PST)
Received: from localhost ([106.222.205.126])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm53413396eec.15.2026.12.26.18.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:28:17 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Sun, 27 Dec 2026 07:58:11 +0530
Message-ID: <20261227013245.4e924092c6-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
References: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 874E620008
X-Stat-Signature: awf37ia5wwqt17qtf3rywbceb5ssbxci
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798338499-521683
X-HE-Meta: U2FsdGVkX18k9k4CPwLTEF46pa09Xi9I28ebteDead3RzxBvCJd6IqH2genWyJKcGoGPq2EYl8+WMHDeq5kSB77LTod6IXnlUWRE3XYCvTs8UGHd85AUSiIAjp0oGCu5e8l8fLsFitf3yd8pKBQKgPszg7B4tmT3IE9pHeg/lmbJMlQZMy9zEK9j95vxPxFwd+PSN5P8YoXBFa1X8pB64+nrAKOZsdU46u+oMxWLcBw687EWzZyMkhLHZadRUMSuCfjl8VDVjbcUZ6twICnvuQQL9vm9C8c9wnWUrW6aSPjGs4R4ZCAdE1EOt9ALOpr5KM0amUEIR5bslP67/2oljezyCf1cx7Ys5Szu+Svlo5ZPwCq9KyJbvAMwA9Vq82uFvkiyW9DY0ckWYA8EPmz1Of7sjfqCvgu1xwAVq5kGTTos7xtuScvXWV2eY5kksYA0mc4PcxXJ3Er2BoZ989SkTZDR2kLSxw/JtYdJVsldmKp5R6t+g0maFu4A2B8t0DqExCJ8xjHohUa0hjzUXcBdFMjwz7Wva7HPH9YCJVrvKsGtx0QdeqAXv9mhT3tzWrF+Y4tzuHGBjWCkhLhHcycpsfC8MLM6ZRx87n+RE78biqVcr8YWJMVYiwJt1NkffPQAlkHidBSVe/O8LuHLnKkaAHJSS4zOltbcfdKpyyFzmueRbbLBqq+yBIXY7bvBxCIjR+wiSVeiCiQSuSrnNrURiiJHNiilfnJnOXlaZucmrvcZLU4Xc53sqDZpuyRVKj4T0VWfYllC/bl+/OB+CbiJ90tC5rchSXWEiGV0Uee6gg6ZMgxeBK4Iu0U9Lnrr7bEAvUyCV7JS582kX7Jf5/lr7NA1p17qZZstiO1AUcRCfu0V+RqXT8Gu+otlAFdgghh3vVfaAxz3MY18flWAQUK17yeXCU1u9I3Xy1TmlseelCYvhcaOzwqZn5bvIXI3ejxqZAJEdPSBRhBurhoJ5Er
 erC+GiYd
 ueiDer9ggp3S2TQC3y5rws9fDpwn7zlGQXmkbcJ7SdX6BFc3T6dPrqL5l59zrDD7hAjxrGhmaNKStEIe9LBVyDJCeg+RbPta2A1m+nzGDoZ/RtYaYqLbFCT+s8OqoyR055XOWzUjqneZ768r9hcFEz7QQJDI1mucTQEcoZH9KkK6VWRQHtx7dERbWA2Cw/3BxYOLBNNkKWdUoTfjCPxaQ9B63y0fi5SnQtvAhb8WPG4uji84Om8QlnBt0fX2abgPEhGngYH76xthHyksYAYM2YJ1A1ZYmTrgGIcd4PoaqLFzUXIWN74fo0rkpMv2Pw5EMvtr2Q33kXdqfDsIHV01RqqZD5NkI+TWL1WhIij6Pprayu/b05ePYm28H55kS/kTJVs+Dwa4tar9d95F2CLISWS7w/sOBje4Yqvavod5c4SMnMHS/Og/44CbO4101OJRQ9nmTlh8Tw+iMOc1+IWb1iEX9NYeXAi4EJSWmNGCaDnvg9rTqIL6jRfX48Ea6W4rDzcwJJ+GR0LOgTy/SX6eiNIh5/g/kSK6vv6xcpDAcnZ12M2gbClHM3JQX7R+kYfQjyL7QWUYghHzFzdaZi0rkOpUkh2+ru/8yIIuZgRszZd9o33NN9C4j1hTZrsasj7wCV+QtVlqjbjKX9y5JnBiYEF3Ip2ZGCQwk8BUEAiebI2i2GrNXDtnMDwEYBaGaEKEPRMw2yJ6uLaqnkef8vYud5dBzdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiubo,

> No need. I just updated it.

Thanks for doing that, and for all the testing on this one.

Aditya

