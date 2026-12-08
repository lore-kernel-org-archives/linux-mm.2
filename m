Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68B72606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+ZLuL6w
Received: by kanga.kvack.org (Postfix)
	id 8B50B6B05B1; Tue,  8 Dec 2026 01:34:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 866056B05B2; Tue,  8 Dec 2026 01:34:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77BC16B05B3; Tue,  8 Dec 2026 01:34:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5F0416B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:34:43 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EFCAF40BE4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:34:42 +0000 (UTC)
X-FDA: 85519852404.11.DBD9FAA
Received: from mta0.migadu.com (out-162.mta0.migadu.com [91.218.175.162])
	by imf28.hostedemail.com (Postfix) with ESMTP id A6AA0C0005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:34:40 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=C+ZLuL6w;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.162 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711681;
	b=qIJX87jFQnxNCrBQbExYQeQFAK+rxxdvuKRrNarzRYX6XQECNhVWSk1RkuC9ZOIl/ocLdx
	M2bevko9uOft4eompqnDI8FdJLHuRTnG7zka0OEk2IFczj9HW+kg0hWwIOjzKzxug0Q7WO
	4zW5KGGV9gYh8Dzm9qHqzk5XUJ9sJ6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WyLemj6xCtn1jsWs8Lu9mu97oOgd0lIZUDBXngwKO8o=;
	b=JXak088DE1esBJxDjA2SpjTSPIaLlC3a2yOFgcCgiD5SuhQz8C9sYVtNMqOiLzbLCFjVYl
	GrLXzzrz5c8tEoX1so6KGWxUSbTfK1glbQyrlNzCFVObX5enndcal4HCVb058+YzGorq/B
	s2qnSwcU9INSWPfyJrNEeZS/iDRpKWo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=C+ZLuL6w;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.162 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=SIcq3aNYMUB7yMBndcYFgxrH0PhQis+wx3ZvOgDRymE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711677; v=1; x=1797316477;
 b=C+ZLuL6wdxzMHz6XtA6Xf44ZjzgDd/1JPc43ZZgYgXZIiDTtKjmHEhJfcgWbm1BQ0wIaJFxO
 vtDiwED2wHzXm9ZnAROJQxX4NL9e8sL0YU+aD2/bdd1YE54LWOmVFQROSe3tNHiJ68TaBBmDq7g
 rDBzivpBbemZuNOaJEi+QZFI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f1a529be294ca7dd;
	Tue, 08 Dec 2026 06:34:37 +0000
X-Mizu-Trace-ID: f1a529be294ca7dd
X-Migadu-Flow: FLOW_OUT
Message-ID: <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
Date: Mon, 7 Dec 2026 22:34:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, ljs@kernel.org, surenb@google.com, david@kernel.org,
 vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org,
 mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A6AA0C0005
X-Stat-Signature: pjpksh7zauugan34if5t9qpayojj464c
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796711680-334767
X-HE-Meta: U2FsdGVkX1+ne1zB68RGpMDUV77VinJGhF4VptY0X9w4H69w/WxxEKW6RxuZ3s6HbziC6Bmon65nOJWIu6kErBg1/ux+XnFaxddU1aNJshqsZ1bMv+j03g7JFgzypijaig3Srmcq490/XGI+zGDvmfDHMetKOCLK68cwqgWqy/LhHeqv6/6YBLgg3ThQO+czgxqEtoK9I5MsLSmDCRvNR3Ky8uoUdOyB4oi/IvDhoKdSed2BIQQC9X2TYIxmu6chhKGj2bCtYbyi0h5+TIuvSY2woC+foDx1I1mjE/VZoDLnriVFFtD1EjF/2euvO6V3KxeYUdPjXwcspbf1oct4US+jtBMoc52DD3Khge7bhi4w24Cm0dy4SbdomuQG5ccnXopORAgWZ4HAecJDcSREsfp67RBEqvxAL59TtZ+1LYpFBq8KJHrp1wBH6G14qWm0oVj0/gxnvTXp0ZX1BRaPKFQPOtGXuo7jQrOguboW6KmP/Y+gVgOVWSLyTCknMQIhO1N+Bw4hg/L9Vh5YRj1qiyELSbPlINzDZrxkuG2lp4xw+sSunpPm4+yA6dDlcY47Lr5/jHTkDIKosrULNTA5f9XmN5klNWkZkwheEV8LYZFpMkXZPzRRI9E60Hrjgygt7pWk7g2hu1mM0U/O4D20HhsS3LEnmQCplSSzcU7IXvoBZlWaXDln521eeX+eFk4GXwJE7XO77nT5fBm8UhYoi6CjmG60Qsds2vHSNRFDfCNarICTVtDz7xwhkjA7aEpWODG6uoE4uEZlIyOmvziw6cnJtFn2q1q2cg/0agWKmRZ5DsB8XoJGyhmRwChXdZ1aNRfJ1HGQXC13lecASMeBjCiCEyvi5RFKE3bIQQmz1Ob8OeggiAPyUZ3i2+dakr9/RKwoH+TrPPKslY7ufLKpyoE+k+QZb0jDQd+VmF+shJsqxZKxGDFyNWZyh0bw6A72amQswNhkrYYF6FOc7Mh
 K0FCOOXE
 p6T71aQ4mtE+Lvvmq9CKBeFOXv2nVDsk8T7lLKy3it2iknB62RwwXC+6VHHG2rRLOPq2bUwXvjm1ggZrmcUUR4ePCB8ECF4n7GLfK4JM4MVWsRbaB1GHfdYQBYQbhXkCo9hHgBrRD3BmjmO6ablWSA9XqiWiQpoofMFHerXhReQCqqYkgJHoZb7GFhpUbyxioHcNERDCtF/ZHzcQKnXvNyXiDiI/lcB6pZ9Kxtq7iOP5a9tIidWi9lcf+YFsHJ1J7n3c+Yb/bXRnw6Q9vyP9loqbjGW0+5dHshNvbRF/blAITLSdBnhaBFFd4x4BCQ2k9aBNfr+0+V9L9UQOYYxfIhYKj+2b+JWnoSAVyLoCzLoK+gdszYS8jfOY8rytUi0tVBqExGoveH3+eGIYm58X0RkbqPiOAvCfhANGs0PEhD5F94Ul43/3Y0mDa1geDaDvr5oKwF9O4MJFGK0G1mNCsp4VmDZxM/Er83sz/4kkZnRPuwfMY2bDeumzhaYjUqwaPeMiaBiuVU2aEa9QLv2VgOOV7KGVnqsflIh+9oPk+v3tivkeOJMZ4ck4Z7t1gbhY7pC4Ahd2sOMp/o8vSni0rjlqNd3wPH6eQSYOMtWwEMnlHgtc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sounds good. I'll pick this up.

On 12/7/26 8:30 PM, Alexei Starovoitov wrote:
> On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
>> Are there any plans or would any help be needed to move this series along?
>> I wanted to share that I tested this series as of e34ea5098071 on
>> bpf-next/for-next.
> 
> Thanks for testing.
> I didn't get to v2 yet, and you have the rebase already,
> so pls take it over.
> Don't care about authorship. Feel free to tweak patches the way you like.
> 

