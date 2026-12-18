Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 647F6606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4t/0l4x
Received: by kanga.kvack.org (Postfix)
	id 421526B05CC; Fri, 18 Dec 2026 01:41:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35C7B6B05CF; Fri, 18 Dec 2026 01:41:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24B666B05D2; Fri, 18 Dec 2026 01:41:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EA9776B05CC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:41:40 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5E6B4A0617
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:40 +0000 (UTC)
X-FDA: 85556157960.18.7748B13
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9529F4000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:38 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="q4t/0l4x";
	spf=pass (imf07.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797576098;
	b=XtOtQ/8leXTISLw8f48wh9LklWJbodpUqfX78OHFk1iQYspZg+zUZKbWeMvNJGnm65iw6S
	l5nzIhrxuCbBO532uumfTqFhJJysFgECz5+J0VXUKBt6yqyURUcLygszPGddg1x4gJerFt
	enwxfdbRcTGacRID7tntyr61Hd8QBvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797576098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
	b=AE85fyJm6o9fe+1azm3GkvbogZB0k7vNBj2Oq1auEtgkYpniADgNY0BgRBcl5gN1QFKIhI
	+GsOFZq6ffvwqvMSr8qRfzVm5pgeAeoX2Ps+JZW13xLTp7I48f09+mdQXdJL7MmUcFykZn
	IpS2wTNCRZBCYaY4flQgeMFgzlG2vyM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="q4t/0l4x";
	spf=pass (imf07.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso3931657b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576098; x=1798180898; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
        b=q4t/0l4x8ig84DwMxsWNEsbX+v+xL9DAjBrLiqqDE7uNOb8RyrqpkGqcPJzBAbu/hG
         pkbqO6WcT0NwqclT0IM5tYuhRFtUDrRYMO21Nw3WhLIhXVSnbkk/3QJRJxaZRd+RzvoF
         pcGr9+FT1ZfyB8WshTivTxFfQEHZLHqO0LDZi669mvWdg73QlLIvH3ejgZldgbldnHhA
         kW7+WHGb4l7k5xT/IYdIpipzkoMIzGKIpJLDX9r00LxQabqo4eKs5ZtGVdZUw6J5KLWW
         75MvUzXC4UUIwk3ORRzE8MdaL+JX9w1NB29I2OSzWQPls7RJXR5ycfUwoOXBGGUzDjUh
         Lpqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576098; x=1798180898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dKRW6fPU/ckwc5Ky30bp430Pscaek7OZMZ4r+3lHUe4=;
        b=HGUSEJhXICnh/zPVYjRjldLMKrCrhK/9LP+1T1gDF8MK3lS8xbLf9d9gp7shFr7Kwv
         R3HYekjwluHnJ5/gVglpHz1QtW6O2iWGSbTfxGRwp3IInLpaD0f5HrEkHJDwD+v6Duc1
         CFO1n17W3tjCfCslBDaugdhEFUd5V6wFHTPfsKp4eDP9YpnT1y8CDvNYCOe/LPm0gHMl
         QD47V/O+iY4OjL4JMZOu3MZWfWzsgwwJRbiLYaPvp1VVXzKRpp/RxfjkV24gkkQVCNyC
         zj23T/3c5i83Z4PCAf7U7qukeJr3RYuiULrzPuqGMsW+YwfI/KvFTZ18I+cG170D9dfr
         5WVA==
X-Forwarded-Encrypted: i=1; AL+hErH45O6ogREcptIOGEI+6kM9FTknkHDwZKqWaZtqWhG5zlt6OoJuq+kT34Mj9+MGaIJ7wZ3ipggwuw==@kvack.org
X-Gm-Message-State: AB4q+uHJqgSGLQlF/+aeHT6EubxdW/Rb11QP639wWmlGZEaR2eERFYPF
	xdSY7fp2xEGB/0Bbsor0l0YnfDFPwjqCLBtPwy0WA4XZm3LZbFP798U=
X-Gm-Gg: AZFdTZc8ORev81bozTGPDri8/i+e8kWBUcXdgrZJxcTXsEf9XobVqqKxALw1wzRuoqS
	4CveaNTL9R/9AwceXxv4sDYoS9+Hg7TbTbBuEXD7CWU/PoFVvdO5x0+ZWHLQTfU4231Hg/Os1RW
	TWJ4rNzyI8p2rA0zthOjcsxTx6gAYBKuK5hZov1GnY5YBUY1ER3NszISsePLfg/TsKUjuWdKqUg
	IdO17nDkUykfWwCDrZLZQ2hxqwOo+hO3xCFnAZnOyNJoH5VC+WFcLAhkirUu5idnaZGnNIl3qch
	+SQgRoxJIfFWai70KWThsfI0mdV0Ija8UeJkgWsjIskjbGdZNBDz03fpShbBeOdgpr5CT2bs5xR
	oiKoqsTSBfXIFZkDzOfakYaxQmMYcX0ZReE7xhlApcbmO824CQQVkgFV5c+uNYoGRnCIUe/m3wO
	CtrileSXNZ1S0dOhDLsgr72e2lqpIJg5xprhtylJ97Xg6ajfFrjKYvF7uDbO8XmBqW645Fp8/Y7
	vL0/uLq4tlZVVI3tXV762De7EmmtGv9QzaKWxaO/TCC8sqLoKRtJfFWfi+2Ii3rISrGwaCtrsZW
	VCQ363nEa5Fl5nxOLbVMIaKSQJyNHWajO5rRZC72ELCUv7rxCsc+rSw2Rv9e9aLRFjb+3HmQ4gI
	fOTqDGHRKVVyDwZ7IVdMmGYuMB4eaf2kyOiUCHmk=
X-Received: by 2002:a05:690c:e650:20b0:8b4:f787:a127 with SMTP id 00721157ae682-8b7d8a327c8mr13716797b3.69.1797576097668;
        Thu, 17 Dec 2026 22:41:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm24967807b3.4.2026.12.17.22.41.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:36 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 22:41:35 -0800
Message-ID: <20261218064135.52649-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218020213.182489-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-2-ravis.opensrc@gmail.com> <20261218020213.182489-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9529F4000E
X-Rspam-User:
X-Stat-Signature: frkk6g6n9eoxcjmgmhu1u6pf7wuo1wpg
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797576098-364246
X-HE-Meta: U2FsdGVkX19JrmfLtrrQjPrnfDWalvVppZW9/MFjq6nktCyB9B2ss5sk8OOVwOk8T004OQkDliTUDoaRTrQpLehZcqjmQ9WOhbVIrQI4xmzlnpsTqSWi2JvJAguBvcB0E88/NWMsF2kzufVOfRBIAOtNFKvit1pf7JwFJelWiFIqUCYf/pUcVcxsDUI8O6g7iwl9WNvuuAPgibsZ0PCTFe3ja7Cd1NMhR0a3VOaeGxX4SwcXKSSlTodK8ohRVDBvWOPtfbzPmBG8mp5CpGJemJUuGPslULxkoME9dpM/tl4PYTTII54b7uxQaRS5FbOOdM8IvW7qrQbwIwTp5jpP5AUclwD08zfpDI+jHzvXcTJ2I0uWPqX9+yq1wFCFoYFTtQ68HV5vzQOSDiQiV98rnVpHRQX+8jj80c3sFt6TkI+Uh4CqmqQPfjlAEjqQ18SLl5TlDbQyxueZqBstDKJ7xrfjQpc/nwgnZPHfpBmY1FP3LVoPZhDxTKa8KmTE94KrzhyWDiI6or9Ad3CS8HuFbrNoKB20BabmgLFPJPDU3MUyrfT38flJg16kyMWOnkg6jAvZv7Tk85qyqchfhKqLp5u3CE7a7Byv6A1scs4Njg8LytjMZC9eAKRbngiH0AkBKBjw3PST6BoP/QQWRFFPTmNFgZLFuGl2e24exTQ0RPXEQS0rrbXWQgsZlRBKZzZXLZDLHQgSlKJjq7/s1xVXUTaBqrePShkvSAihzd5kSpPRg0unuJTyRQh2sw4VwAIedUwdMWA8SEklP+ypVdpycVfEPb24KuRnLa1kkskwq58M67ZKbj3luO6bz7atbsqF6Krys5WoDEopInKBrIKPJXyAQIg4jXJCt4Jh14nOWVimpejlk1wHqCrCBtS5Q43FMAYxqO1LAB6N1Wx18pPYTe2UAnPV9aNiZDuufsseTL90NFgrXTSnBeZzNaDC1a+7lQBs8BlCJOjrGe/e0nW
 vSFER3qh
 ft8GHN3Oo7ILR8RylvQKf9uCC0NDAf6738eCd60e4EoMSbuF3Y/TScgMoFxrhLh+vG5q//XJYvOnDnGyxc3rMWNepq6vjqZlizu2pwj2QQjXEscxfCLmmvZCRVifxW+SW+Gjic3MvJFpmoILckQg6WswM15BWWgOb51whu96vPq1SAORNuH/s07gypqOCNaLHggoQi0KiyRRw2m/Q9n+lPOQjkn7cx2gQUkiz3z9yAwTkYslVetJkhsjdXHLMwQDX+z97N7EV0O64opjj+uTD/0L80V5OQLuM5lMZNPFLooUWzcRfhUIPxEm8TTXkIbgdezgcWAqtSuncITGtcvROZLMAWwKHGVjYtzs/d+XFsyEGWafsAD2/vf/m/CuZSqYoLsXpa4K7e1UuguxtZz3EB5r9HFfnsZd2OW8PDl5qiT6wpSSdYt5GZi4PhnmDvwVJhhPIb0OBwn7k3tqSNHFr5BRs5mHt0sexvzUh0iG0/134W2NMKzS55h1Dv7x0wHZN1/0QZu+cxcy6qlY0gkMoNYaPIT/6o+xsj9U1M87sXmBj/sOCBPBI3CTZ7JBwb5SLsELfqDJIQUGgoTkV7ChK+9aFB43Gi2CsSGDDMy5gOPvG6fCubbK5vS477DuW/hWBQXhxY8sNjbNd7KeIx+f9NUF2rWjaudQc1WjWfZ8GWh0N1IbrL49RDS713oBOALmqKuilKjV3rtkAUJX4zGEye1tWf2j+gAQOS4KZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The intention was to see how often submissions are rejected with
-EBUSY due to queue lock contention from the new in-kernel
producer path, as a debug source while tuning that path.

That said, user-space producers already see -EBUSY, and in-kernel
producers can track their own busy count, so a dedicated ABI is
not needed. I will drop this patch in v2.

Thanks,
Ravi

