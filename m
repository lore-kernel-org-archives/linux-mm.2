Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2579606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSlfJAiN
Received: by kanga.kvack.org (Postfix)
	id 12DBA6B05B5; Mon, 30 Nov 2026 14:04:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DF136B05B7; Mon, 30 Nov 2026 14:04:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F36C86B05B9; Mon, 30 Nov 2026 14:04:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D2DEB6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:04:51 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5A41C140BC7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:04:51 +0000 (UTC)
X-FDA: 85492712382.15.FB9E455
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id BA6261C0006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:04:49 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XSlfJAiN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796065489;
	b=s1wd5AlWi854DY9hThsc3S8yXU9WnhPXjEl50DAJYU/6gHShrLUqwF1TT9QE9sTHg5vZNs
	IuQffz0q+rU+/qu6QhGu1j7HHjJ+qleXlgeVjl1lqCYmBGEL34lyG9i/uTC6KvuDnmzCp1
	mzo26r18j58j5RdmU7WhXoIea+DN9rM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796065489;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OJgmQUWZHyA8JDovBFdSyEdRGwpoY8IL8IttDq6ijh8=;
	b=RbakExbTxj8natB78AfmWFvUzo4iEApvSg082t2N1u0GTcKpI+xn9mdIyQtPmr22YjYGrl
	x3J1Fa+UkeY/+LOn93kAUp23Gu4SCbtTm+2F+i2t7veXLRcAnGqtUmMigGQVqEi6fmM7SV
	ZibXeG2yDxIDVw6g8zM0RS0VAqF+mLM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XSlfJAiN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B01B60F74;
	Mon, 30 Nov 2026 19:04:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23411F0089A;
	Mon, 30 Nov 2026 19:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065488;
	bh=OJgmQUWZHyA8JDovBFdSyEdRGwpoY8IL8IttDq6ijh8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XSlfJAiNEhIghpsiybhaq94PYzTNQsMgPqPkrtgsROWWU4QdKNDXnQXU3xUhDlgt4
	 diezK2ccYwTWgVRHztWCyo7dcfW7nAU+Kh4MxIhGB93dhO+FjWTKTyWQw8RC1yThw/
	 XzqD+abw2EJnTy0Gf1FLUz6yTAq4syfeJMILzDFDTfnq5CXYZsFXP4He7QDgK+HnKL
	 QS1ZOgm5f3irGbsvJ/TifSw2mCfjIrkaJSJkVU1k39NH2+9YODFJ/ZE+nqXvo+HB3O
	 XMWvgLa+rj9iM3/o5+rhOLFQZr/u1TG2m5LDqmoIWVQ7gxSlckBQ5bJ1h6FjnbQrQf
	 xycw1TUNyLkqg==
Date: Mon, 30 Nov 2026 20:04:42 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/memory_hotplug: return early from try_online_node()
 for online nodes
Message-ID: <aw3Iyk4do3F3qXyd@localhost.localdomain>
References: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: BA6261C0006
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1ub9dzriqw96akrwxa4kyk9ahn9kbx7r
X-HE-Tag: 1796065489-458147
X-HE-Meta: U2FsdGVkX1+vXstNlR0fttli1UAU9IuCQEnF6EeF0fleYn7zG5imYUBo7uSUy5FF0yx3/qzM3vo71HyrtWGItVpOfgrs7O/Ky2BNvKqwnCms1DwWGfTpgZ1QDKYT3+0/dehzBsi0hgzE33dXU8MX0fQCSAZd46zXjFkQZEg0uPeyNFT9mDfHogB7+HEIPgbmK4R7F6K7LDy/VkR+3N4eiH6WxGJOqkIUZBioXBacGmy9ZgsK25YM8XSPytFz/nbeMC6mqA86b3QyRCIhH/aQVHh5g8LIwCdKeTSCMaLQToIO6d2eDe3bwX+C9SIxKvzaIAA8UqYNx6F0jOF152X1OzZjbkLEIdPsb6kBsXbjyqXbv82iFju0gDg46fzpZwH/r5hirVNmT9HxHKYiq5kgkimul/CpVCZ/MrnzA2D1NLMeL9tsYEc5wQv80O8WO+iNJuyaDFr7aME3a+IzP3VPeq3VzCtc/ECd9aQtAb1Hurt/r51bY/Gju6UhWq8/5xipsdzJe7jnE3ZaB9H5lY8N9YwvUvZ/0siomV4PqCURWGhjfC+aPbF9y37JWUtab7RLcYkSqYzI29C4wmDkZTFcns9i0HRE7BovG66O/XT68b5gc6Tdo8xRQAuyBjIKK3OJ2n67VnxiQn4FL7iYIAwG7N4oeT1nHnOl6ycY2tSecCSDDpy1rJQh/sN/cJ1lRUHQYCGohJV1tZtLKOG13SB5AsGTX4KqVdMnvNt9ghEJR3tzuxQj4W6JQybzFWtOiLB0jCQbu0OXG6du5cA7n6kdfp91P5jcrdfNFgXNOouZZwLXvX/TW7UryWayVlEfb35DBwPLdkVL6FYigSMArGzkFrHDEj0MMmCgKoJ2Ucd+JZBSG6X1cwpKGLaf6sMR72NTFHd0rzrO3yk6sU7PBHvHOKQXkhYhJSxHO5lKs5aPDB5mGeptk6d9oesrMGyq4hBY2Cr5JiIsMjWdT6cxUcZ
 EO62icqj
 bc4LhD/4zljvIWWYxPQGkKuZKmetnfnj5D5plg+RV3+yRDNke/TQ1FkLBBmQPwY8Ki6A1yU87nauKKYyESZQFNbj/uVsseslc5m/q1rRRcHyq4+Lsfrd9bJutS9XALAv4t90vk6N9Be0GWDsLLC+DOLtRXNIpKAeg0u7GQ9BwmRIoSTvMM1g0G9wlalpO2afOhU1pXQvPRGWt95ccMsSjlVjVKAHD9k2brN+p37CTBsWnFo0tx2f0fKB6ht6iNWNoAoCGbl8Kv+EOqthVXklaz5pXc78uObgHppWq2HUnF1Y6BrBcLBkl93ie8eYP5nnQQdbdq1uYJTSDYhIvjpKzXSC4SNmqgBSlBCma9MqOg3prvFuakHlWH+F3OZOvuqbhEG9Jv+F44tw/1kHpG/tGk07TH5LZstaCZdqUiwHjKRhWAAGxep6ERCtC28K6bxVxqBEzae6Ik86KyWGTkA/CbCWxs/HZmGerspnjpyv7SiL9Qk9JEVIgHVbo3oTKWLWJYhY7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:37:51AM -0500, Qiliang Yuan wrote:
> cpu_up() calls try_online_node() for the node of every CPU it brings up,
> so that a CPU on a memoryless node that is not online yet gets its node
> onlined first. try_online_node() takes mem_hotplug_lock for write with
> mem_hotplug_begin() before it checks whether the node is online.
> 
> mem_hotplug_lock is a percpu rwsem, and taking it for write waits for an
> RCU grace period unless another writer released it shortly before.
> Bringing a CPU online through sysfs, as done when hot-adding vCPUs to a
> VM, therefore waits for a grace period although the node of the CPU is
> almost always online already.
> 
> Check node_online() before taking the lock. A node with present CPUs is
> never offlined, see try_offline_node(), so the node of the CPU being
> brought up cannot go offline concurrently.
> 
> Onlining CPUs of a 32-vCPU VM through sysfs, base and patched kernels
> alternating over 4 rounds of 5 runs, median of the 20 runs and
> interquartile range in parentheses; "single" onlines one CPU 0.3 s after
> taking it offline, "16 in a row" onlines CPUs 16-31 back to back:
> 
>   case                 before (ms)           after (ms)   change
>   single          24.8 (24.2-25.9)     16.7 (15.9-17.3)     -33%
>   16 in a row  143.1 (139.8-147.2)  130.0 (127.3-133.7)      -9%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

