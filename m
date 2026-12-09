Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A269606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZE0pIUO
Received: by kanga.kvack.org (Postfix)
	id 1C34C6B05B2; Wed,  9 Dec 2026 10:41:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19B1A6B05B5; Wed,  9 Dec 2026 10:41:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D94A6B05B6; Wed,  9 Dec 2026 10:41:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D71A96B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:41:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 71687160437
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:41:52 +0000 (UTC)
X-FDA: 85524860064.16.229834B
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9B78740014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:41:50 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pZE0pIUO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830910;
	b=U58mCEka69NYo2fdbsiK5VpQMn4IwCvIzkgDui7XVnuv9pmoOWkVQKvMTCvVWsEd9Gezo6
	KwSF35aKvM/ttTMSObuej01tjhOZ4msmWnpVPUHoXXQjX69pO7Ep+Z1rIHBnK7E4+RaqJ1
	hGTmBdQDVlxEmQOx5h7P1C8nRoM0I/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
	b=ZLHv65RbsJc70GxTFdgNM2VaG1jPU3Kg4O3Tgl50Z5PMtzXmiM1n2qIOBBMYaRSyNSlTho
	2zXMUyQDfss9QIkZdjanqHDXr2sbDIaw8nI6zkUTZNZYq3LcGEtW8tCe+Fx27RoTfJgPC3
	kYbbTwoEzW0wsM9bgcJQv8cHSBhNVaY=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pZE0pIUO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e07f81c279so742503b3a.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 07:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830909; x=1797435709; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
        b=pZE0pIUOAu2k5NFfOaGiH6LLv+Thf21NroR2knoh7FYwC5z7AdvwGUIoosuR+fcQjt
         YEFAEc8FN98p/d1yU5sX1KcrHgJVyZTz2kG8xYV4cxiLhsfOuPlWe7yAVEYdqt9AJW6W
         pOmQxv/nSsOjj0DQWcI6QlNDCCnL0F3LGvVDALvVnCRg3p8GyjelxuwbcELkZWmRxw+r
         KCbZj4aoizvCR5B/xDlhqo8uPQigAIegwzctZfxfWcC41wjctKJs9SEl5/s3tknqlmth
         Ob9zAMqreSLatNrTD/cRWawM1JIe9kMVA8iyIRNGvVbZR4g3yLcbG9mvm8jn9kyNBDy4
         w4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830909; x=1797435709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
        b=j1jOGZ0J1Tq5JI0RmUmF+d1Mo/MFVpIivD6esHDnV6wtIU+vdMrYyp85/8i5kUxliA
         qDHKG4OHcu6JO8g2X4vwLBj4VtLp2hU5lh2+5dRvaOrb56l+76nBgTY5M93TR5X/tI5e
         K3DudvSKjx8iPDgchWWl8R0PHpnhRlL//w5yg83w05gd8TXBJqgGsq/TUAKYpUcoM5MU
         TkMM0taBXUFrc2q9y53483LlkQgbxUgCvlcfKUz5FnB9U4H+Cl8pxD7sxQM8XtXyTWzh
         tVFFFvtqdrZt3VBWBGwBMIRZHn6AYU6KwZKVizRq1qj6k+1xN7n/Jl2PzioRf8Obw9OB
         FYQQ==
X-Forwarded-Encrypted: i=1; AL+hErF8bdHu+8bkuyA3bOJCm+xTGlkk5OuhAChkhcr73iVuV2ONv8rKcGdKpYz0BKIMmcgVh20LIESpaA==@kvack.org
X-Gm-Message-State: AB4q+uFqrnXZk98YGJpnNJ/eXSV/iThNTuUu4L1F4lCpfGdmp6fb1R1q
	clXhoBfmwPlgG+b4GQhg/KR38OLh2CKp7gvD+rgDvosLR9dyst7Z2BPf
X-Gm-Gg: AZFdTZfEHYV1iVbKAaDZFBBu9GzqVndPPUchJoCHiRdLqc0gzHEBgBhy/UNjBzTodPB
	pL3BrNGa6H/cMrTFPu4FpPj/zkW1qCiXprwAyp19e30Jb27xBAKYxjKFPbWTx6HKRNUJWcrqAvM
	Ba82veQV+qE6XZRlZ4N2luvlB2h2f5/84XtxqpNDRt38JuP+SGECG4UHKTEMbfB6OkuWgAn6zrS
	FgNzlCZvxk9PZ5LCp2KSeYYX8E+KzgV76GZPkEEAxJGMf/cYCIKqE4bCVRAtjJTWJo21SD8/18m
	78EqHo0EIbajHxUuK4ngoJP6VUSsLLWLfiLyVduJusG8ZY0/w0cYPMCfI+S2K51RuJO3qdD24ET
	G/lBX0XhDhBDJxwli08f8cE+Wxm7Cu/EdZxBdrYkxI+/LixCDeZJTrlkkK90ZGX45uOsLlQIRcT
	wd8WxlEEJDNc1StU8wmaWdtuCa2NvNezGMIrPEkpKJU2bDoOLKI5db6TdV6aQhJDRZFV0eab7hx
	5OyuZ7u92zwHjjdSvfaXRsJYwEOtqb2aVnlqeit0rawGQJ3xpomyBQqaN/gpD7W0PYPYPY7pK+J
	DfpffYUQ9DPlc8Ouz+XB/4ACEsHb2w==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr3685457b3a.25.1796830909352;
        Wed, 09 Dec 2026 07:41:49 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc579632sm1990442b3a.42.2026.12.09.07.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:41:48 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool on node 0
Date: Wed,  9 Dec 2026 23:41:43 +0800
Message-ID: <20261209154143.3403122-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
References: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5zt89fdyt7cx55ofyogrkfd8i1wbm8po
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9B78740014
X-HE-Tag: 1796830910-495785
X-HE-Meta: U2FsdGVkX1970rQcormaDfKx3s8dLwi5VVD0r7E0dBQdS8LKxatypDavdqYi9WEzjK2DMwfH3QOjo68xV0AhUwQ+7lM31Vars5SOd3lC6HyaxWZes7Zp8icLuN5wT3hbJnvo6wxJRobhSsN5GpVn8eElbrhyKRqEFMB3bc7kqX3y/qCbCmjxFuxi1YVZUs2U2nO0AJhj8TSoc/Y9sEeWrg0iDL0LTIz5843JoxrEZ8Tkv1Fj061rw3scDd+T7irRayMhyAU7HKUaoVaM9+ibivddDCp6M2nAeZfiG2P4hTFAKcdTFm1jeuSb4Geoex32jFQMPggaC/y4Msmb4zfTUwzRoLUqLFwsS44jI9a9R4RnUsiOsNpuXlo9M5ZKluVxtOxCa7aECz73fVycQ5HjJcm2feTeGmu+ARgnbTH2BlKrflJwNZZvLNnqrbjDaE1iIg+npxC7Me50Tj2ELerypNdylaDYTXfS+j5Qn2IxQf0Z1fTasnyEYgO1VxUOUKDnUww1R7jSX2aKVPtUSoGqbjW99iQ0uCV/R9QRBkk/sYHGnO78CmYwdMzY1P007rqDLv69sFGfGSAxUvr1yX7mACp0yZ7Zr9e2aRQ7wic9bGEOEWm3y1IWTevOXCeMqOozuilQbHuDgqskGd1SeUYrJBiBO0q2JRUH3XaoSCSAqUGfLwzkRn8SSxCCv7TzRaBIPp58gX+jxLAbusaZi8yuxV/9mIZui2ppWd2REeBcftBfGaENua12jHbrsVMo5I7eRdTM4qti/JvSDIAH9jKXqT1bFOktG5tnDumynWv8iHshUthAzeLoSggqDBr2mjnlib3wS4pKIfmsbFeP7kc5tmKw+U+brAJHCLSU8FMtFGynQkX4AiPEZ4+08wposVkTQdoT+ZK5aW/QMGJHTF1l84imhBxnWiyFEMJjYQ8vJVROjV+0e7vYkjKp48fXqlCjQqX7HxxE9SV65lYb76X
 5j0GsA5Z
 VUqccHJFiSL5nx7HBtibwaXW+qP4TLZisQyQ7PVUPm0GyV8Kg0KwEiXfImt6T3Co+P1Cq1aQUybPGvTTqwAq1kgL1+WncGGZnPV190m+vUERMdEA78Ua6Wlu3xe5nhOKWkeJOjweNC92ljkWleypvkIAb+TCZkL5WlTufY5Nh/v99LeHYMUJQo/+HSBODGb5D6XUN9RCIWgp8LvEsbpd3vlZkz7+OciYcjs6vkyXQhO1LTHm3MOM0bmJ25Hu72ua7qLoARtm21ucHU4SaKZO4ZYnObCnTUHZI/JFCkaLiyg7h+Zo6aoMfDE3rMdbliOXsOYOkAaVFhSf7XwoJJKn1hHRC9bew+79DuLkbbqXXJC3TO4XofEZ1WzAXEtgRKsQ0rbVmm9J33UKJLtyDm88M1vI70Uum+KIVqGo2Ni5xh/+FxZRApSCMgLAEHJNkTw8//FYzlVRvAbCa1NHWyc2TBAb0ACUcrOwCrQYK1XhARwDlszjHbcJ8BnJBXX/VBs7C9T5K7kFYUxnab7fLMuwU7lFQacPvcmLska7s2QMSaW+s+e4qB2pv3OX2O9Fi2e6btY5MKx9m8sCjExwaLpkaLzDdN1Ubuj5DFHHXmwh5yjgbg4XkPrUCZ9gixY5NZTED55hD6sCyDhtKSvc4NcH2jbI4Y69X5LVLMkjetOEjpa3+KVeQ4GYXYO5RAH/VTsGXjck1ZYSC4593QTPqlbjETv8gTaOlz8LTQsvp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:17:53AM -0500, Qiliang Yuan wrote:
> setup_cgroup() restricts each test cgroup to CPU 0 and memory node 0
> when the cpuset controller is enabled in the parent cgroup, while
> run_test() and run_multiple_cgroup_test() size the pool through
> /proc/sys/vm/nr_hugepages.

Reproduced in a virtme-ng guest with 4 NUMA nodes of 512M each, on an
mm-new kernel (d0d65ff2e433), running charge_reserved_hugetlb.sh
-cgroup-v2 with my four patches to this script from mm-new applied.

The script itself only enables hugetlb in the root subtree_control, so
the node 0 restriction needs cpuset enabled there already, as systemd
does. I ran it both ways:

  cpuset in root subtree_control   without this patch   with it
  no                               pass                 pass
  yes                              fail                 pass

Without the patch it fails in the first case with the same rsvd.current
timeout as in your log. With it all cases pass, the multiple cgroups
tests included. On a single node guest all four runs pass.

Not tested: cgroup v1, and a kernel without CONFIG_NUMA, where the
fallback to /proc/sys/vm/nr_hugepages is taken.

I tested this with the help of an AI coding assistant.

Tested-by: Kurt Lin <lylin1023@gmail.com>

