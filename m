Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 853DF606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0+tPN8w
Received: by kanga.kvack.org (Postfix)
	id 60F0E6B05CE; Sat, 12 Dec 2026 06:24:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E7C06B05CF; Sat, 12 Dec 2026 06:24:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 525B16B05D0; Sat, 12 Dec 2026 06:24:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 36A636B05CE
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:24:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CBC79160C2B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:24:15 +0000 (UTC)
X-FDA: 85535097270.22.18B9498
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 05F1F140004
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:24:13 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=f0+tPN8w;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf26.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074654;
	b=VvuwKUDH74Heb929Ah+Ge3nVCb/SiHgJ9CMPDX48K45VMaLAIuVsapowSI6Rgnb7Aoh3dZ
	AOgfEOH6+3jGbTeYE8+pxRxzqo3VLS3FR7LcfO075xlA1eGFSyZyxX3mLi0UPWKiDTk69D
	VvHJbH2zbT3l9OhvUkr8gQjyll0r8aM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KYYtFmvZpHX2qHYyTEInAV7IuHNtebUGEytP8xzhX90=;
	b=090p9V4N5ICgI3MhFZien+Z8yYOyAQa3B9g5T2gOzmJb+WUWODYPAtO3y23myNPdQstTO6
	u0MghJOA6xmK28HLuGqSY0nBLoQrkP+Oet/8ZR3qe6nTyV1AIi+toVQSWnUUHjpiH55hW0
	4Ttf0XDCo0kdsnOM6KqAxRGhd4Qe4WE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=f0+tPN8w;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf26.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7879E6182D;
	Sat, 12 Dec 2026 11:24:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578331F01564;
	Sat, 12 Dec 2026 11:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797074652;
	bh=KYYtFmvZpHX2qHYyTEInAV7IuHNtebUGEytP8xzhX90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f0+tPN8w15rBHJ5/8qnB+9gr6dZQKe0C5dGhHoiYC9N8rzMM9oM4Svey0KIQAy1ep
	 527697UkwwajY8cbhDhaPacBOgrV4R8HcLnFd9MTmFnhLmOyP6iUiNLau/2mP4eJhv
	 ScIG5okCex5x1tCIRJ5eAFZ8sLhPOH44BZHY7pUM=
Date: Sat, 12 Dec 2026 12:24:07 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alexander Graf <graf@amazon.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	linux-kernel@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, diapop@amazon.com,
	mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	iommu@lists.linux.dev, linux-mm@kvack.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 00/23] nitro_enclaves: Fix enclave release, command
 retries and the CPU pool
Message-ID: <2026121242-robotics-snuff-4f0d@gregkh>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
X-Stat-Signature: kmuwfcnp3rksriq3m3efm14391c4apwm
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 05F1F140004
X-HE-Tag: 1797074653-368050
X-HE-Meta: U2FsdGVkX1+sfpnFa1gJx6ifb+ZKQ10HOa37pcVJ+CHqdH+9WWk5ycE84ZI3dqvwx2/84NLHlxO2KdhpqwT/7+8nfJBjZcUxzeg2HeDkC8MTbjsxvHlmJNYLwnt/S9M49mRC62xMlCE+4uefgqLANBupH4phNG7BTpperKcI7fQRGXlEQM0uO+C12waA9G7wOJO9gBP00unezQ3T+gTjebaVQW7VdKTRO4ldrsZt8Kq3hLEJkq3VIB2eRdrh1M15JDB4F9HLo+Eyl3/CukBQOE+bgTe3w5wolh8KmSwCLiHiYDtJtDMAZzTO8YGxVkj7QnoSVmcYkqLfUe2hMK0R9iJ7/uM+e0R8XDQi5csCpVHbXkKnXn/dOZOJgqbfks7vXdZVctCo1N3RS8crZOKoxTIn+2GDaWtC0qeb3TbtmV/rPZl7pUthnUaJCQkXfUDlznnWFSsHfXacQ7o43oz+H6jIMdJn+l1XYQ6ErGpiQl1m96mcj5euPkjfbAiYMwIvr5aIH+mdcBxOEle5CL6ZyDZLwIVWWPxZ9saWnHdo7wemcMVI8lRwYnDBtaUX1tYYijhGR2Uw++Mxz0Mvjsi8+OYjs8V8FM+3QrXQi+zuEjb+TsM2PyXddR1FqSeWlwKFTG3w7ojsLy3gYMNv9/Fxy3hP10EgL5kX/eiab/yqQFsEA1SJvHOy1hbcF85GAxfQU6daOP7Q5KRbmazeCCLggikfSEeIgF3JNJ6VWuX9/erm55c3/Pyu+iXYCOFz6r/KKEbgGWf+vQm0xpyjB5o1r6GnObp+XUBHgfTs0cD1LBTtmYKv36dHurvcyFV9mDdOc9C3iUBTpCN17VIsNjqQiecMN/TLfGeauHz5aa6QivyOO9O/xufP+8vvvGb8VYegMmckRTkIoWx4cmYREdxH251hVSI0dZyb18G0lLyGE6yU+acO6V03fkqh5cz5YxSY80RXjMbNC8iKccPxx5I
 xz4n6b5m
 LWnrqeUGgIw2ZDzgG61faxozfR1+PDoHwCxfrCD+c91njz691tYH0gaY9QVGCqy/9zf3AAb9v4TZcZqQXtaKmNCV6qH6l0XMiKpV1NccSqtlr9lJg7BUjqqPTXkgQFWs5YToRdXaI9di4Liy3WECJ3Og7/yAuunLNKbeCsFh/TefMI9wP8psptXQZCeteXSp4OvIYMbovEsTq07omn+KWpDwUdwI1cc3KnpKAu3eIgJh/kXjTvn2WYrYemlJ+gEjA45jSvpOcDy2yXV9hXxJTltopa0P7DCJSbTDQY6JiCFH6G8RBxY5iVoHkqY97WejZx0Ht+AJRbO3uMwtoO5zjrq2/+eow59tUHNuyQbGClGRy/UhwsqVftpWJ3w9tyLoIs80+8YfxH2NM1vbABs8nMcEyjTxHzaWfvci6lqedruMjsYa5FgAbNPFkjAwUf6Oua0pRuXF+94mUgcnnnssm6OjYda/gUhVzqVOYVK7oS/SV12cIh8G90s25X+2iY3oK4EkGgxMJR2diVCWiljXRRQCLfUnjtY5Uq3F31lK7dqsXDGXzUgkGjwqWx7rg0kJq/vB2eJlEqTOJwRmgauh7WXdC/pkWSTUxC+szXlz5RuYakiRndzSLjnjYN1rCJQggHmqYu3zBMxBna6k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 11:13:50AM +0000, Alexander Graf wrote:
> While working with AI on the nitro_enclaves driver, it stumbled over a few
> issues in the code. None of them are out of the ordinary, but they all fix
> legit corner cases that are better to have fixed upstream.
> 
> While at it, I also realized that the MAINTAINERS file is outdated.
> Alexandru Ciobotaru no longer works on Nitro Enclaves. I'm taking over
> the maintainer role instead.

Does this replace this series from you:
	https://lore.kernel.org/r/cover.1794300002.git.graf@amazon.com
or is that still needed as well?

thanks,

greg k-h

