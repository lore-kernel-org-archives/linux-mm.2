Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB1BD606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FB+lsi1z
Received: by kanga.kvack.org (Postfix)
	id AA9AD6B00EF; Sun, 13 Dec 2026 08:30:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5A166B05B1; Sun, 13 Dec 2026 08:30:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96F566B05B2; Sun, 13 Dec 2026 08:30:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 22F706B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:30:02 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D09F2A0E50
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:29:54 +0000 (UTC)
X-FDA: 85539042708.30.58681DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 07D1E8000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:29:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=FB+lsi1z;
	spf=pass (imf30.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797168593;
	b=BRaCL2qYDUGWvqs3nLWpLmlVuoXWgnb58DiADJeh8XlsXiMlCQMsw04DfzkOi5dmWSE6Kl
	2L5XokzOMt3EN+YAfchH1lbyEvTWtbFqwT7ayU7jrEndG/AIohzY8KOLRt1vK/LmriFJ32
	vZXhxkaZZ2zHRDFXoFdna4ZGpIlTv/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797168593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Kc973iCUCMyexOSoHPeSPEI3ErEROuDUwJkH6EXf9U=;
	b=5L80MQTbtYHRBff/mie7R1QJTg7lzvqqAi7GJKN1RE4kHK6ydAKgSqscC8ds4vCiWW9Ayz
	OgOd0sLoNOQkIk6nDweR5M4mfxNYSqC9xm5JRnsatD5GTcjKZxku0sJOEzw1hcA+SgJ7LK
	EMuJo14VJIabHqkM41d13qu0W3KzgsY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=FB+lsi1z;
	spf=pass (imf30.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 490FD605F4;
	Sun, 13 Dec 2026 13:29:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1461F00936;
	Sun, 13 Dec 2026 13:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797168592;
	bh=+Kc973iCUCMyexOSoHPeSPEI3ErEROuDUwJkH6EXf9U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FB+lsi1zbHD6zAdfXqzPle6efVNV9rfrJ2UbUZv2E6T9iw6ccqhezsp99wpLgQfXC
	 8OTImB6/Yvh1YsHEV9en0OA6BlPcYBrpqfBDmNGTJLozyy3Ghv0HjOaUbfBpWLKvyb
	 3QSyD3L6vP1zc8nXGhkDaATIWkLn9rLhBEiRIzPM=
Date: Sun, 13 Dec 2026 14:15:16 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alexander Graf <graf@amazon.com>
Cc: linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>, linux-doc@vger.kernel.org,
	iommu@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, nh-open-source@amazon.com,
	linux-mm@kvack.org, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH 00/40] nitro_enclaves: Add support for Nitro Sandboxes
Message-ID: <2026121356-doubling-duplicity-97ed@gregkh>
References: <cover.1794300002.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1794300002.git.graf@amazon.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 07D1E8000D
X-Rspamd-Server: rspam03
X-Stat-Signature: moy7qw6z4m96uiiizcjio4qo5epxkwen
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797168592-132536
X-HE-Meta: U2FsdGVkX1+/Iwod1WwSYmdhsKfQveqyvU6hpoxmfdSOsiVD8/k6E6oZNUXRyafmJwX56J2G7OEI8OTMktHLqSNoTUz2nMDmX/t7CNFEMS5Qs0gLA50/nEtF7wSALHBWG7Tz+P5R12b0SRm/VwhZqIVrknjBcZrf8pK2z96HWPf/jv3D0lnYuZYoAsOLc2M4GUAyV1RR3XftRUwW7wFhtlCItv4EA5kgrdD3jHzkmqfhOTXleSiOuWJ8m518VqTfA70ImK1zm6fwT9KF6/9PEk4VQsoc56kHlvRKKsljvDRhPtzZuNH5gmY7BeikHufDMiaoELoEQC8gThKb2j+j8Ddn18eeU9vUgufGAXsHHvREa3ioVbyMTffPeqwxKzOHvi6y7eqJiMw4+0hYRhW8Xlp8Eqc6Dt258LC9cCco0eGKFcHbLXY4wWNCcqcIOsED3NfZ/eUiKhd8lTG8V6dS9BTLWXYjiU3OXPg0MitGf5omXTlUgzAfl/2ltgu4L0XZCU/reOApdyHjUbWBrEXbuDtM4xRNRGEhMW3R7iUAIns+FRcgeUP1xs797NyqwN/2IepobrJXP+Il5Yym12Citf7ZLbKHea1M/voB2xEqj7JF9BLjYdYA30mfWgibFzIdwRt6LE0anDjXoDG54xU+IfLgFyCegT9uWZRBKe7SWpKdfU2HQHnWWztiGlDgmvau2W8SWFlNRsFgkdUbLLmBIEMy0xj6+AAsYZ4u+OwKkXfEE0mVF01BlC+dpqqkSA5wTztMH+j3mggpAfKk9ZpFGByXga9hUn3s35EaUhv+sdWg356nb83DqChVFV8KtiPk7Ez4sI20bT46FnXAgqd7VUN9G8lMHrnu6G9fRmKJw0CC2MSsz3RALlFHABl0P4w4C/rT154BknIxLgjp7T+FQEYJaLxDSMNeM6OCTK0LQkIq6ZivKqGWmF1gvkEslz+4qYHTppSw/gHclkyq0Vk
 oEConYiV
 kE0oOvFz9vaKJUJ8ePIGlYKhn6A7bXPALgPI7WbNM/OZIwkIzSteu/8Vnw29SzjIUPeQs23Iln1zHhI2l9NGaK9shk7F/d/bcfTVRYbFwazTvSb5wxlFSEmgkk+DYJPEKgdsxPF8JNMMEyPcr75wzjMwyUaRurxg3d0a8ekTw5FEG/rpJaXrlTTmfI6CC5ADBcra96MrQonLC20dQ6qi3uWTpoUOrMyqwoLOy6wqzy5wn2u/NrZFVFEdH1CR+LJkjJrAdHIXAwJafDc7tgkLC6WUiKIdPLtFXSZ0pkKzM7llqDnqPEL1KiOvrhXoCjKtzy4w5aTTy6wOgCJQADmvIccfjZn0D/FIFcMysxsgdqRmKCkjfza0YfiQX7k3imeuTvhvVE8dPfzC4OMG6jIdKsgjW9kvcABQNqolZ0J4UYQjykd5+GL0Y63p/l+5h2VnILuUIjYoLLTdZeLs+3+zEX23kQDSTOCZw6nxs7n3ol41jkBcKE61F09OylEEgQtooz+G6l8J2PjDbSY5K+cW7/toT4PG8jdToldFMoTU6s3lwxBEHsRKqXTR1k3p1m9UIaeiLIN6BXx+eMISqfJXv1V/0k8YWEU+T5LN6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 10:41:45PM +0000, Alexander Graf wrote:
> Nitro Sandboxes [1] are a new EC2 feature that build on top of the
> technical foundations of Nitro Enclaves - an EC2 feature that allows
> you to spawn a virtio-vsock-only VM sibling constructed out of resources
> donated by the VM you execute in.
> 
> Nitro Sandboxes build on that concept and the same hypervisor interface,
> but add the ability to implement virtio devices in the parent, run vCPUs
> oversubscribed, add device hotplug support and allow to spawn a sandbox
> without attestation, but shared memory. They also boot a full EC2-like VM
> that runs with a UEFI stack and executes the EIF-wrapped kernel as UEFI
> executable.
> 
> In combination, Nitro Sandboxes provide a way to create a confidential
> compute VM for almost all workloads, but without the biggest gaps that
> other confidential compute offerings have: The parent has no timing
> control and the parent also has no control over the base device model,
> such as timers, PCIe, UART, etc. All base devices are implemented in
> Nitro.
> 
> This series adds parent-side support for Nitro Sandboxes to the
> nitro_enclaves driver.
> 
> This supports adds a few non-obvious technical foundations:

Can you redo this series against your fixup one?

thanks,

greg k-h

