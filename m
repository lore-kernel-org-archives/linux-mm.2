Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95C91606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 05:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vt80uMtV
Received: by kanga.kvack.org (Postfix)
	id 5DAE56B05B2; Mon, 21 Dec 2026 00:40:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58BBD6B05B3; Mon, 21 Dec 2026 00:40:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A1466B05B4; Mon, 21 Dec 2026 00:40:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 247C36B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:40:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 96102413D3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:40:25 +0000 (UTC)
X-FDA: 85566890010.22.AD9128A
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2A303180013
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:40:23 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=vt80uMtV;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf24.hostedemail.com: domain of BATV+de32a2217dc9041e9a69+8520+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+de32a2217dc9041e9a69+8520+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797831624;
	b=v4++ipqSK2nIK2+cAE5dmuBLCvxF+FySJNJUFgmr4Beifg/ijveQSeAAWfF2U5HBSaAbZd
	sj3yRSPBPDlX+22ysYT9cFPHffJ6VUYpUtzc2KKLKQTZX1iqT536hl3RjuxAIYeHtiFiy/
	H6drwaazqXQhYxyNi2TPT9p5y4TQX7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797831624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U0ThBffMpwuo1sUqwQPfbA74PY3bZEIxd0iJ2kgbKi4=;
	b=1bnocRk6z3tVQZnQs2/8Wkoox8qY2J9e1JxsuF/MJZ2USI+DbITVQkj1Ipa3hqSsGjU9ZV
	1I42irXSf5RQbA8sycMAidJgIF68GZCqLDe2O7Rurg7G4NoHSYNO+fc1aNIY/MAz7AFQUd
	8nicQETSpO1ZgXT00bv1i1ifcO4dqsg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=vt80uMtV;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf24.hostedemail.com: domain of BATV+de32a2217dc9041e9a69+8520+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+de32a2217dc9041e9a69+8520+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=U0ThBffMpwuo1sUqwQPfbA74PY3bZEIxd0iJ2kgbKi4=; b=vt80uMtVZrKSdFFdfWZvx3pOIi
	TNonFjGIx7s3NeIy0HtVqdNlgj//HtnJ82af9zL7QdntyrxFG++qB98XtUTaGmg7T7VOPfBx353xs
	HWnH1mUrFWV3U95AdyXfOQ/MM1n2vEpZhhbpwZm9Wr3DjP4yGi9Ac1fknvTmrWVKdJ8Seu5fFlawE
	RyMeXSYhyNDBcP4aQeFgNjPVVRCjdzWwWoV5QMOcvKjAC84cern0cDQ6yJYgSEjaVUVkVXUqz8wTL
	8aMEEjSUsB9QfwpWGTV6RNDTka298DyW61LqxD6sk0hHi1gSBaieZyHE3DO4hEP51vYJidNJlAcU+
	imWvMMBQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW88-00000007DjR-2l7X;
	Mon, 21 Dec 2026 05:40:16 +0000
Date: Sun, 20 Dec 2026 21:40:16 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Waiman Long <longman@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
Message-ID: <ayi7wEk7gUHQGZx7@infradead.org>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217170850.3003141-2-penghuang@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: uex6eampx5np3fkbu7eaapun57upguta
X-Rspamd-Queue-Id: 2A303180013
X-HE-Tag: 1797831623-146484
X-HE-Meta: U2FsdGVkX19D6ZBTU+BBZESCFUSiZ6FqZNtIfmeOxiGhHEipYKVZCVqCZaGnLq8zy0Cwd9bmp9G51fNtWfpOy8skChdWoXMsPrQpAjY4HKnz3zIITsWuciSr/irylGaf8DBR6eXkqFp6eNz+7D84LbjPVlOIO8Xa5lws9HSxA6ARWABKYl7x1CFo3ou8eabtEPnY0wPqHv391WeizCcbyw65wrfREZKWNDM8hjW88kIOu9KjEHjgxZWolkb1GUDuBb/722celCjwtucQnE9u+g9ai5qXccvXjYNsVmCDVlG7AIw24z+2avM1Nnb1BpSrH2YDvj1ecELnaMiVST9BCFhYj18+lzCI+0l7AB8rVhi7awg7JtT8uIUBhoN1BHoj7UlHaditTYiPKfftW+0RI2rZXIeuQbWc1ICzdL2qdDtiwJadE7sdLuaYb6AVHxNoSxuaqIdWyL2flyUpC9n2SDC3MqXJX3m7tFoCVCMJMTW7kKR87YtevF9vAs9MHt6dScut92FS5brcUt4jllbyXWPBfa/nxC/KrIQ38NMrVxrJDCkwl8G7ZZ1hi/8o/cwtTWctO12Co96LuYkebw53rPWr4t0kfDbH7cWUDrWDYKIThJLwUgSAlAnBw/u/QzG1yhGjlQAhjHwsuquAobZBsmSQVF7QROEYV9Qt3htKC8xa9i7r/KdyFVpH1ht2LSDNEJBT7zMT2Ued4lfe3xwGLBm4klUruyAlrfgRWjqeHERKzAK8aswC0wn2+6O44pU5hFLrjNlRrDOW3JzE2/aMOHPZXOc5jp3pby3JMGwxHS6+3q7LSn3J0RFRzRwjdk34XPZUTY6Hku5DEQCuJmjE7guH+/PKi+4JHGNoIOq7HN6UGPuzKm5Tqr+8gS+4jLdZJwJKjLykA0CzrVWJAaEJcW5knZSb2IgSy/7XnjZjTyr8eIp6T9js5NF1MN44QQ9dom48ECF5ZDkeeNK6UEj
 LyNVimTd
 zbiP+w+EnVofXC6OHDcJKFCs5e1YChVGbLIm9VNVaJoujLk6Pe7bybHuJEx6Td2NdC2SinpJh2wtBTLl7lmLY+8Mzt2UrCrhnP90EuVkq/CtB0oP3al+3JLdgSECEgWjh+h/cXc4AX6pKLhjBKHbG5n6TeEN8LMZdYB1pPSN/+Obhq1+1xTyHZKEE3nRJEkKL40oy/3thD2L6A9HEQAxKTpIWRwUDZHHyH8ZyDpDt6tFmNSzw/1YXFvxwNaQtV4NsnY3dO1Km1RVc+6jmkyfMW96FXQEhu/RNkUCQ+hlAtSj7irFNt9RLqBuNFI849sXq3kUdUQ1Hb4/W0zjSHPSdAm2qnSW3kTuaFRaJvTpz5VYu9K5yaBXiFhYZG7J98nYiMInkWBBDY6DYqEfXUPLjU0LBatX6NS9TivoAPlOl4rKJ3EQxlYPgZpU+lSCiV2RLMTD68ocgoU0ojkRtOHg76lLkPriTJK1Lx8odVg9xQxUuME6GEIDFLpDMVwWSRZDjfThdnI+whFuQjlqrec/K3vmYERYy6OIoZFpeHk6lV0V6F3p+LaUaga8E8fz/W4TENkg1snpUJLdwxf0SXJqKDDMdmA+jExas/0/BePVD71Nilk0GjxH5lSJGfFNujLPecjVgye4NaAxreyBEo4trUPgUOKPa6f3Xtb7Ac6mdWA3nJk0HGDf22EMMV5IHWYt4N7CdsY77ax9lM3wERFoJrUp2xTqVGkL0B9yFei/dZG9uWKE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The disown/own API looks good, but it probably should be split into
a separate prep patch, with conversions to it right after.

And from grepping for rwsem_acquire_read there seems to be a few
other candidates.


