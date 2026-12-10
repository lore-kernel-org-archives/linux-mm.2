Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0386606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z/cfD1Qt
Received: by kanga.kvack.org (Postfix)
	id D70F06B06F7; Thu, 10 Dec 2026 00:46:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D48696B06F9; Thu, 10 Dec 2026 00:46:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C85946B06FA; Thu, 10 Dec 2026 00:46:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ACC516B06F7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:46:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 42AC9C01EE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:46:14 +0000 (UTC)
X-FDA: 85526987868.25.551DE99
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	by imf28.hostedemail.com (Postfix) with ESMTP id B06CDC0005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:46:09 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="Z/cfD1Qt";
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.133 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796881572;
	b=eaFqrEG8ZUfFVab7bXDjs+JYyvsLbgk8kxLBfCxgbh1HFjNpv6JEa71Bwh8oFWWyxhdfoj
	/AIz2BYy1y4PLyzbH6L7BtKiHf94mjz8wUacYBQLHJr/kiKISzWfomg4mynFbRIiNyGgy+
	eegRySqvhv8JwJQu+SyXyaP5e8P2BEE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796881572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IxXHY3G6nxEGpc8uUvcok1DakVWvM0ApEahBOrRNpbY=;
	b=MYEyH0PAOp66bmgHl1+6NtbQtfqOKS1rN6narKtcChhv+/8GTxSJ4D73XkCKH822naBLP/
	ZddDI4DQlM8u0anY9SmX/+cGY8yWl3s2yD53Y6j8ctNl8xwGXAN/JAygTfA3m9K7SGHeJw
	zsPnvb4qrUjbLNjIxgMhybOCHn+7jiI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="Z/cfD1Qt";
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.133 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796881566; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=IxXHY3G6nxEGpc8uUvcok1DakVWvM0ApEahBOrRNpbY=;
	b=Z/cfD1Qt8pUXq74WTP7GfbOSdxaRjM8+w9OV+iGAcoEqD/3Bvco/4tTweSbJ+d0zzkQXfQRvBkjyDqZIGY+cM2DBOq5EvMJqABCqDxWB7qIJZyYV0kvzyqXOmO/IGFoEY81PDh8WmyDgvz5A3Y42cyQKjipkZQfVbi6QrJiqADY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=15;SR=0;TI=SMTPD_---0XGviXj-_1796881564;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGviXj-_1796881564 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 13:46:05 +0800
Message-ID: <4076d3e3-306c-476f-b3a2-6fcf133bd221@linux.alibaba.com>
Date: Thu, 10 Dec 2026 13:46:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: Barry Song <baohua@kernel.org>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org,
 linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B06CDC0005
X-Stat-Signature: we3a3g1wsiqzcu3ucq7hnjz1judnf5fy
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796881569-62849
X-HE-Meta: U2FsdGVkX1+ufl/k63HoW/RSz4i/O/TJm9GdOvRI3YpNmYwo7Om9C1uQWROfi+GR6yaC5duFK0pOl3g/3bH/2pKsbS4Kl7r1SidgobgbnBUiHCXjBjFGwY9i72DmtmGdlUJgNXd2qr471PLDohp5lN6lcxcIfG5xh+ktcSzVeu6H+HHacr650nt3ULMsmDGbty4nfeGDtDgiKcAwgVMz2YtIeORVIQct1crnsQkLbKKABebuh/uAXGe6nFquSxndbD2uA7jMdVACu7VmdX36S1mdzi0IM8ZEUgQNbnuIuISK83OZBwPggpM7jQgQ/4GkQxIo3/ziFAmTHTS/qeCLGnlF4MFhmTKT9uZS29EuWx05DqB4vn+Y9efKZaDoPnokfGVuw5XLSXPz5qZYKmVH3eCpYyEdtDrV9vt1OG7ktFEbUAQPdapfKlwN+eujAQo9gw/u3kn8q4xEMVUQbfEY1H6jwzY0mWKCHmRbrlmDoHYmCJLcjx5rk/L4nOGqOhltZclfSAesHJ9oK4R+MYupcrtD2i+a4MBNQR/MJAfPmPO2ejD7hfcXB2TvYCzvMKGQKhMDTDX8+Xi3/t1qJDXjOsxZFMPLdlv/hi4FAN2laqBl20jKCUyEjoj1l0coZxZNLpIJZTqAw9WuSyzj9+O1whp0PL9/2MApVoAtDI2YS8c/5ZpOmK6eCsXMYpv0aAsXhjd7E4rMwm8B+Rg2OEZG58hJhYRebDkgztw9aS3PiQ62t7WGh5ptfM0GXH8YF/0v0CbZuRrpvOXgwToD9Ajt4xTDIuIvC1v9fVpSi7hxWKkvJyTZaXG3bXNSopM3W8+Nx3Nd/ushtaszRsAmYmvjiJpsleekO0gkAtmqtnrj3OcnmahGnQaYIGAZcA1fnIQc9cVQCAZdqj28IY/eqX/OND/sBIlYlttPx7botSb50zsQ5KKXiEBLKawRZepCtAHO5oGX+LISLY0ceXNAyI7
 OYiJ2GDr
 x2G89o2h/2OBpyDwyUero+wwJSdy5A71uBmvLXpRO6eHykitYEk4nL4Um9zu9xEOJTmP/uvVItv/wVJXCqWU2JNisD6siuJhgI4J+zuSSyPTLADsRVJ5FBkpu6GiJM9Mq7J3EAKZ547HdoziYY6ZN0FuY/6tawTp/RjAeswai130gioCMgskqjKHlU87xgSRGAJDk/YjNXOU8WbcZpkol11cLORlogByn6dP2BzV8b0LzNQWP9JEkovTcvaVD2W8CbekFnGxb0Is5NWZbF5+TFSbvU88xdx+oTZGnefnzulgkLL9jSbKYqr6Vs4Zd15prTN+FNYVO7R/99VmdhtyDdOwT5gRvAjpf/WjPOFglgh8qxbtVdEuK3RrBhwQmi+aTl6oa6G96BsuKqoBq8gRBiej8vmPmpSWazNR8uRNxi/DpsGKyzsXpUzhuDzXlapAxq0Lwrd8chlZPzRW5zd0gFb8Zs03XPyeV+aizKebqY8kHdGjo/oTtDdvz/enGvnonbM0306UDDgQa5lCHIdZLQIRDSPPtlakz42JJqcwZI6kq7K7UWdI2f2/lXcsAFch7MXWU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 6:01 PM, Barry Song wrote:
> On Wed, Dec 9, 2026 at 5:43 PM Baolin Wang
> <baolin.wang@linux.alibaba.com> wrote:
>>
>> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
>> options are testing-only configurations and shouldn't be exposed via the
>> shmem kernel command line. Instead, they can only be configured through
>> the top-level 'shmem_enabled' interface now.
>>
>> So drop these debug options from the shmem kernel command line and update
>> the documentation to make this clear.
>>
>> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
>> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
>> ---
>> Note that this patch was split from a previous patchset [1], and renames
>> the parameter per Barry's suggestion.
> 
> Yes, I vividly recall your original patch:
> 
> https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.1789701677.git.baolin.wang@linux.alibaba.com/
> 
> Glad to see it come back to life after nearly three months. :-)

Yes, as you know, it's a busy period with handling fixes found by AI :)

> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for reviewing.

