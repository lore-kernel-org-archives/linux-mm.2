Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8716606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfMglAl/
Received: by kanga.kvack.org (Postfix)
	id C8D096B05B0; Tue,  8 Dec 2026 12:39:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C64E86B05B3; Tue,  8 Dec 2026 12:39:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC8CA6B05B4; Tue,  8 Dec 2026 12:39:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B77D6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:39:03 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2202D1A019D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:39:03 +0000 (UTC)
X-FDA: 85521526566.30.9E43F63
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7F51340008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:39:01 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NfMglAl/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796751541;
	b=QZdysPZlvNcduUCPZxm4IOahPwVU6ctEYJB5+uP049bJYyUAEADC695bC+oZdwIyb18xJm
	eXQdm/xVUMPgYHxNlHc37wQVq0nGXtKJ9RhS3nAxJSR7lELKFfzvewkB/2HnBApMWohHuZ
	mqwNNHiR6X+0R17wrbOkzptyb2qXZcs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796751541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wwSJv3/CkLe5YKeCLhhWcIkM+L9PVV4bVhkvMPPywlU=;
	b=b+GTpGqPrEDhxcq9+PwZQ+gV9cS91HaAdsfD9Nai6DV1wJRsbu0ZEL5BvoDShmWLaU6DWv
	tc41ajhRdonHU2vX1S1Ehvn30e1Z5YGjy3yOrRt7i8YTUmgTymMV7z7U7y0Zvvotvn039h
	0vidxYTqBeim87T6yIhHvWzY+H3wyDs=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NfMglAl/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C22540DA6;
	Tue,  8 Dec 2026 17:39:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E79B1F00936;
	Tue,  8 Dec 2026 17:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751540;
	bh=wwSJv3/CkLe5YKeCLhhWcIkM+L9PVV4bVhkvMPPywlU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NfMglAl/TOeVQB/BbB02LXXT8cqQIyx7ikZ/loqD/mmTZfYNpsuYVmNHMGfER5l0k
	 ax9NWBfzImEGPFRi4v4kLoShNpFgK1hFOHEh3Mz0zF5jShbuzY1Q1ES7nr/uSXJNbH
	 dRbS780RoXRn+liYYjAtI2e6Khi+MkTXqYYc2HmEuhgPm6rliADEh93Ig/JRHS80SW
	 kot7/aBucOHhbiS3+rTUrEqL/U5Q09uMHplGrV+6GkfLt9ksRjNvxYTtA6WtxRM//o
	 G2T7M67JLATXHfZkqLBKJffKf7bQvhTw9ez2FDPMQzcROtkAg4XkucoGspFakqP9Rm
	 HrwgYkCH2W5Zw==
Date: Tue, 08 Dec 2026 07:38:59 -1000
Message-ID: <3d8e9f814ae1132b015efa8dcb1a62f5@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/12] selftests/cgroup: test the frozen state of a cgroup with tasks and children
In-Reply-To: <20261204184041.1489976-9-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-9-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: enbd4g4s7614be3dhsfdngby7p78hurz
X-Rspamd-Queue-Id: 7F51340008
X-HE-Tag: 1796751541-308775
X-HE-Meta: U2FsdGVkX1/rpnefZdlrBZnozD6X10IGIJ6uiZ8f9f86L19dtJV5vIpuWZFzABGxeDVlzHhjKlLeb6eSW+C5feywvmdx9Pux9FsMGhbD+CnUXKGgv2bjQbt886l1zSQ/CKv1b1K8EGbBmE6Te1i8cyS8A+HRoUGvgWYFX5LpXyRr69gmZFzJVVDjcn2MMUQM04ImKEw1Y3Rk1jqHUpwXQPmhX5P1H36/Y+66n1McMUIplyommxdzqJgpwvWcHVgF0GceT4sdMaid1QJhCyb2farce6kVS74iLraXNDMQ3sS0XLJ8ryEr51/FiThnNCbo9mYV5/zcp9SXXibHzTj0V1QQidLiJH9xPQgYDUsjckU83WA3EzFmlD4AK4xc5Mmp95reD3eV81+JN7WBZMRp/OYqHLCl3fxm85IGlzE9lMAR49Qfx+Ct2GKwx51ie28vRsih6zh+uxr750uj51fT1fUZJG2pubMBOEOFN4o9L9tGNAT5RWC4qOnvJg4nHiqyqKXzlw0G7PQ+3Yw5dybWpgkDGc3YdT5/pLTRXvRnzdC1TPRt4ZhyepuHmWH/4QGK2Sqw9YBB924L8Yj4Y3eV789oQ27lYGZILI63Q7hxXtbfWqQkkyalbJJSCWqE8DINVqY6cTno/aD69lDlU9gPPbA948EJChWW1rxnVcsp+Ktlbg4jPcuou9ISga7xl7MLwZxBOk/AMjeIt4QtzQyx6kYK2qoAwXqTlQff41jnMluyW/2q5ZJN1KO2u8Qk7xpxTkknmTGV8YmM7Tzx5QBBxJ1Yw9ZzJC0Zm03sNTjpH110V/nlfDEGa/2xoHkhvAeAIMDD7drT8aBT+fVU+occK9mVKMPpPsjIGZFKvxjBbq1rxdVrRHVWeoYisQDa3APK2MWRiMCmUYjkVfvQU+mD5JEs30dybTqqo9fmJd4K/nfFZqZ4nyQw8Xy/vyQ0qIMy2GuhcakbxSviaeUQJ0E
 vQUapKRn
 tnmPLFSsTCivo4FCSoOoyRDrmGVsn0LjlB6AsL+0AZvMt0ygv88tqg7oPQo4wAdtMCyyrz508eZdzK5j+JhHTKepBHW/pfOlwCSQHVwP9KhUQ0KVwEdQXwj8npfsl0q9+2lhWT7G6c4+ct+F+QCIeaN0uKFPCshP7Svw5oBELjdmESMjKqmwROIotYxGT6YUH40WA3o+9oKXkEs41REDz1SyE35NCpWUGaGRj/4YEHD8VMAwDCkoOjRCV7IckqzlRuHrWH9WQDPutSHSO6D+hvWEjPwIMBOQicxskMyUMbHIjstNH1pRD4t7uYe6sKw18OMZehS02Nz42CR4V28mrahd7X0x0qCFiA/YqD3gQQrHsMO5JtXgATuc5Yk8Xpm2arPpifdHPZ1/QpFTZGDA9o8qjQFcteOch3M2qSkkKSnGSott7U/X9Ob1r0Lj8TeoA7Q24aGBaKRkMAmVkD5KFCQGQJfOlI6YIp+YCQ6F0e8IS2uNckb2YQfZbwzxi4tqpKs1t0zMhACOcoMUWxA8Z7uTkckBv+CCBRs7rgqTBP7X+kSM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 8 to cgroup/for-7.5.

Thanks.

--
tejun

