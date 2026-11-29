Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01E53606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=japHj7tk
Received: by kanga.kvack.org (Postfix)
	id 371B56B05BB; Sun, 29 Nov 2026 14:00:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31FF46B05BC; Sun, 29 Nov 2026 14:00:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EA866B05BD; Sun, 29 Nov 2026 14:00:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D1CD56B05BB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:00:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 34EEB40862
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:00:32 +0000 (UTC)
X-FDA: 85489072704.14.1DAE79B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9B1AC10000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:00:30 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=japHj7tk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978830;
	b=r3i+uguXJUoXb4TDJli57VLoQRzYKC+CBY8spKVANeW+7OF7fIVsM7N7jwAnWm+/9pUGcJ
	s+Y5XCAzbn8RGClonfAV0e1U7P00cAeVV0cS18DRGXA3A0hFIHn6a20guhvCjDNnnRzsT/
	0uJHrgrMbBTOQf6cK1medAfOeVmFmHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978830;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RaczgxB9OkrsHC9tXJjIUJbbmO2CURh0GHnOW/AoU7g=;
	b=GnvVt3w1HHpEigRgDHQh9Ffkf2zbBr2NFE0DN5espG38QxhyLYS1dZbq401doIylHwn2D7
	aoqwYlPspbJXY9IgzbBjXKlfd1fTNrD9o7muD3x1WHQkqOWMAunPQsdj+kl/hl7YnrPwpA
	s/HbGy3n05XlMvMeYnIAVG44lVQkUyg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=japHj7tk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 38A0361870;
	Sun, 29 Nov 2026 19:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CACC51F000C1;
	Sun, 29 Nov 2026 19:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978829;
	bh=RaczgxB9OkrsHC9tXJjIUJbbmO2CURh0GHnOW/AoU7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=japHj7tkpjVhJnSo5hWXGDGlfmLO5L0cnyQhjbw5qlhUUyHs/8r8hR72YngUjyKQR
	 x1x9BCeepYuHm5zk3PRDiyR1Lnw3bUrygrhfDvAFOu8kKuZ/aBFrks0YDQaQ83uyMX
	 j6usr3BKMJ6HVTpbL3zGYuuHsvOuPt6twKMMPFEY7qSI0xOeJmb6v++gLJrAbtlywZ
	 1ENKkxxHBAOJn8tz02Ran/WZFvrLXqI/slspFX619mUc/nCFF4oLkgYV8bvLQsKD/U
	 FpVKtL6dmPC8dwpyzCnELvBh7hjVbGo1IuKpgqOV5LOjNNNvCnCpage8H4HJrYVoIP
	 q2653t3GHKMCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Pu Lehui <pulehui@huawei.com>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	David Hildenbrand <david@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] mm: fix uprobe pte be overwritten when expanding vma
Date: Sun, 29 Nov 2026 13:59:47 -0500
Message-ID: <2026-11-28-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-uprobe-66c-v1-1-aadfd58e836f@certik.com>
References: <20261128-uprobe-66c-v1-1-aadfd58e836f@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 9B1AC10000A
X-Stat-Signature: jnin7nahcwnwnwkoix8s8dw3cdnig6oq
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795978830-716433
X-HE-Meta: U2FsdGVkX1+0JE4/CH+rVdq6z/+eQGRHMgjNjJTm+vycI+fPgQWuTKH4jABRzM6lVVcOic7LIlNq4dh6zT3vWxOUEZJYZ+KRV1k45hT0KfLliRtyc0YhVs59aeYxVJKQP7JwxdGKTJqteYdg4Mj2wc7DELJuSIqWxv6QLYMraJEzKTBucbvtCKwLklq9wjabBXDbglWoe1delNy4uf6JyPfnUQSMfY5FkWRvLz7O13DI74C7Ki9aMp6D9JNIaL8f0xOqe3s6fgVSsw9pe2TnBCC9AFwPiJdGel2FIbpbzYZrEA0E7yPo0e+SoRUAKe/u9MeSKTrj2LW73B/Mi8V/xy4ZKIBkYXBHh4OlAHqDUMDvRonABKRORY0jxCl4an5+hWzknE5PSnqNOrvh+E0IXr6xycIBrSuZXGTQYWs+H0lnQ5fmawYH48NxW/FFGtno6//SFSA8f6ZYjyZ3o6xptz9Irt5jIz7/MospN0g8ZQtQfxS9IHJUTNegi3yToxe/MsEDqJoryxHqx+ZVslvcPi/ksgQ7SxOLgwkbYf9odMDsN5NFfYa6Z6JmYwR+jeWLMGGpcroXkcn5UvHnFqNK8C1TLzToKSbGPBhJosdyRc8pC1rRf8N8ql7ug3G2Lzx4j7n1r9MEKe2DqEVA7nn1I0lObR1IMOIAD9ueD1xFvYVBCPV20zH6r48O8V325drxZEvIgDM0aG3xc94QCzJzs3ATQhrJOvNzzEttgPmLY5EqLcSym17CniGoZJLWdA2LDAx6a+sMcBNcskJj1A8soTEbPugniQxNPSeeNtCofzii7iAQLlywa6Ea64ojICUGF4/EXYKS4jeJOVJz6RYLh9WPWyF65GoccyBj7IJXeOVoyQdw3tRYlszmV6r1KTjfQ0uEUdRxg7CN6gEGDH29EDgS1NS2Ov/q03wi4hXWyoL2lJE4p9oiMN7vOcmRqy8PnIK6WIQtAJ1AibDrV7p
 Z3nQgB5O
 6DbCegIkVxHGycTZ1PThJldXFRd7Q7SZkhspf26BB4SHmvXkT6To1go6+cfyv89D+MzNBMyI/P6k6tC10drl5wIbGeFJKEe6bNyg4hf46C3bvsgDZ9BU2RGnheiAiKfI4PegVwWb3xWWa6jHnEmQkWXunrIhPSdzjNsoeA9p7Q3UbIArvunfRorQbwM/UbC+6sKwUzgPeXy93wyskwqzMZh/F2vQRa6/3ieEO16+ga8UKArBmO3PXW9hUzmhwkToLZpFnEoT13S9VpelZBt9lP9EJlBhRMRXcr70HjKjcCSrZgq3SOLpj10Y4pxuSfglfINCI2k/6ft5DZ+IxnmAJtNIZlYAVdhS1H+t5Q2wlT4fmPHGLqiIuaKQZS2oO1/tb/3qC3lYoOiYdU49IuXqQbgR11ajqCtlXDDqgtqaI3Ke65wJ4nVwuWjk2pQ+/E1mP7KvD6B1yofgqjJSGRoHyqbceEyBu1iGuuUDB9PPAAtVXhECbI0QBbiFZLsn7rcm7ZygjkornQbDhw4MsfnUqfrnPOTPlAS3uhQqMiF2ZvbM2/UKUHnhmFAmAs0mlN1eoWN8A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> commit 2b12d06c37fd3a394376f42f026a7478d826ed63 upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

