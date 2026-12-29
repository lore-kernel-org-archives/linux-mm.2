Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65F36606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKDMQ2i7
Received: by kanga.kvack.org (Postfix)
	id 59AD36B00EF; Tue, 29 Dec 2026 15:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 562A26B05B0; Tue, 29 Dec 2026 15:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 488756B05B1; Tue, 29 Dec 2026 15:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 20B4F6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:59:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 85AE6C0AA6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:59:46 +0000 (UTC)
X-FDA: 85598237172.23.E44FC30
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id C440340002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:59:44 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IKDMQ2i7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798577984;
	b=5DJn5GWKb/13HqmtaboJfdtUnRu5Ens5tCD9ZOgVkFqTqTx+CfZvMb7Sx11a9grcEhNEXH
	AZ4XTAayTB83xq+oXeMMui79tLcM95je78eNZzSpKirhZCiD7iojKau+EiMUbPMQ4sJTP3
	VivAQQJjvrVnU030AHU+hjTs4zN3kCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798577984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XQdZtqL97D1FrrjKXEnQb/ThVm5jJ5qfCyKsmFToFCk=;
	b=q5cQMNBTBupKV8GmM/+sFQAZixjW09OZ6hlkx1UFWWIZAZtx+8vCajlvjStZOFZgWm24cg
	3ZtTPvAzetDad1Va7HnLTYhnRwpZ7HuhTHAMatwQYD2526uOhrA9eZDMdkgnWBe4zicMYu
	TRFTTqMuVeUEdk5Q3TMLgJxX3IeucF8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IKDMQ2i7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5CA8E60245;
	Tue, 29 Dec 2026 20:59:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC2D1F000D9;
	Tue, 29 Dec 2026 20:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577983;
	bh=XQdZtqL97D1FrrjKXEnQb/ThVm5jJ5qfCyKsmFToFCk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IKDMQ2i7XBxnrR+T2KSu1eQZxxizj2EYhs1zh3jQsuMkdvUzQ0yDVFQQhISlv2AoV
	 Y4zjApJl1Vd4Uys31M1NxLYbc/xY5abWZKBj87Y03kEMGDgdJCg5aeayQ4KggMYyYs
	 VaK22dvTQGsVVK3Db5l/hxG4gTrh6S90ZPjo3+BtLtLhh/DIGTlx2FZ/fDb2KBT4wX
	 ONJhMQmoNP8cq9WADUpFIKsGKvuNEaLmGeZE3Y6l4tQHtmrjLu50EwCrBRDQpv0O29
	 deXvM1/0TSaqM0l9wRqGBjcbd7uSJsJWCR78l0PwnyuFW0xs974//H1s2TaV9tG18J
	 oYr/ORn1p0Zyg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a
 value
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, 
 x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com, 
 graf@amazon.com, hpa@zytor.com, liam@infradead.org, 
 linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com, 
 msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <ay6_H5DMDhe04pJ5@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
 <ay6_H5DMDhe04pJ5@chrisdown.name>
Date: Tue, 29 Dec 2026 15:59:40 -0500
Message-Id: <179857798018.942462.980846065312020988.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=582; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Y82LPiotOFbC00S9lhmiOP3xFYoES26Jwx0nlf4FvqI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNB88ERtT94tLPt+/Q9HMQL2bnwygAHqvhlkuy
 I9aaY6rlAKJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazQfPAAKCRC7dyhM23N6
 3g8eD/wI6bhVM84jrLDtwRrz5UetN19fh4uPRVrevU0b6iLd9DF+HB2AqBYfWXSA0a6T8Rx/6B6
 jTGGZMs0tsG+uHIeZ5hl72mJ1bdTFDk4IBHr5uOScpCKWdF61d6Cz5LSm7ol8YhVyVLYlNR/R2w
 aykCbvFSfQIA6fs1ln0D13gN9nJUTCfZT30UM7h0oXzAawIU7wEar7nJKnYHpJAq+lmlP+LA3Nu
 a0YLZg4iS0MMELWpSN/bExcZ5kZeyKFNxwHzvmK6qtTx0yBsM/9U5lTWwfZQ7tTKf4/0Vd1sXiZ
 J7xWmbZZjULeY7aUSG9zImBEoUzEYgUTT8YYS3CtYMqbJ7XfqUDqeKYVtZpJM3/lOOKjl3mOIGD
 45kYyeZLmtjHRsGVRYMYD/ts3IHlT6dGC0F3b6Yi9JQnnOskiNP0JxE/C5nw+ITJG2nMpJGI/yi
 IpG6hV3KaWZwcX1VHX5MZ3iUo+/XFAoEdlouRKq4EzkGPlAgqEwur+cTI9oauqBlmajWhkwAwRo
 2fsRpLCzemjY/mV7WLq0bWsWNPX4bK9gSxsVYr8IUlwSUMkmQqlrbWCIv+oph5/yvXwNKksZ0o8
 HG0J14K5/wNl5h2jRwfEhdMraj2SYRCaFEL5pP47MGd4Y584dA0o5eBH3dEfH50MniPgTIv1RxI
 w1sCD332ouTPODw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4zot9x38gray9xbrh78nbnwkhjqg1gaw
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C440340002
X-HE-Tag: 1798577984-269606
X-HE-Meta: U2FsdGVkX1/GCHgOYpT002ZHKeHlx1yfOlJMIs5+nc7HJLdUVPEfVZOHYQXabVOtjPjDg/gSYEprx7Torob4DMdclHO6i/8EcmTgVBN6txoEooaNDyDEapYSZ1xGwi62LDfu/KR/PZ4fzYqmWn4o7C0O2AlhanJX8+ljfBM7VDUWY+sAqnRVlu83aq9X5lT4/eEpq++/pWQg+bhpgbNkE4RCuU95LD2ulGirt/oefa5+5SgkXMt4hYzjJfvkNc5784BITvJ3DqcH15LM9IEo7uBe6drIriRfOS3tPm7jFoFBIAcbphX/usyzIBi6HoUtYW3Nn4FhWt6OyXIofuudz6+jo+Xb67UKWA0mJrLxMZHEg7CDprTOubKZl4jgbODs5M/9KbmUNU7+ea8eHdpbGrr1pBQ4PnrGeFzHWLBeVQK9WgznTxTQKxPc6nXiV/IcEQXZjW8ffeKsQymC4hCq6ZjdJzgALE3RRNMZCXTWfWaNUV0L1aM6cRdpqQfR8HyGDUfRcjaRgJXj+fU+03G2H3B/daMeGleiFdQVXL3iXV5gY9bErPEQPeCl/YQ0U82idAlCaLo4bPYdy+aDXwCHUDTpNuPPevh2F2ZpR0FQjaxtCyQ9XYZmlmYmYguhc8nh9ywgXbgfVxRPhXq6HlL9eQUzFBBXzx8hZiJxCHYDJj9EQ9iiZlkheto5myugSKziMGOiCkb0Wsu0INVjk2PHPsaTHyt5/5hccY0y0yDar49YVfzajh7xauRw5lCaS0kTlQsJvzoTrmXtgE9OWgn1ImRmmbYUyjSRgqJ4Z3wA45cGzS/83z2t0pX0OC18bdemcrjVGLrOdN1Yqf7DxQab4oOD9WSKuUGPyh4/+g6dWYV0DKOeGaTwTXGZ1dCIeHKuid35r0KeHqzw86d3M82Ua1sSmBkBAY6innukdoPaa/o97SXBDVzyBVT/6l0eC0f2rDpoo/8Fj1cisLcivxt
 jNoWknPO
 7f1PE84jxWTpzXP54TSEz1nu6t+wbsTovgEkFDUnpdw5zJ9UkB2B3aHCKJyksf5PoHH98ImZObuLdBJ1fHMD8zqkF+ClMYuRHWwHVhmUl9r2Wfg/qg8Ab7S1PjS2WhnY8XMkvRprw8A8O2dmghIhOvKvWFD84Bp4iGz6zYT/P+6XN9f9dyWEPA2j+zlcqxdPIvu75DeE3My6JFFlx5A24VFsAJtfiDnCx8Yr6d9LbrsHlA2bH9fpWIn7gxeKRON0eLyO7IjbxgKyws+lFgPcpSVsO2u++4HJp7Aj/I4yZCiLQlJL+mMPnl30iazm5j+q8kI1XXnTaXxQfJk2EsvrkGbipX7J9sQLEezqLY9SPJzxtE0dupbtuWrl4l1VodhH8rOjS14AEw27vMAU7rjNhJIxLrY/AQ1nbG1mEs1793/9Keu3IfmOrCtY6KgrdNqjf7Oc+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-25 19:08:15+00:00, Chris Down wrote:
> Hi Pasha,
> 
> Pasha Tatashin writes:
> 
> >-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
> >+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
> > 			parse_gb_huge_pages(param, val);
> > 		} else if (!strcmp(param, "mem")) {
> > 			char *p = val;
> 
> "mem" has the same problem just below since we then call strcmp(p,
> "nopentium") with p as NULL.
> 
> Please could you skip that one too?

Good catch! I will do that in v2.

Thanks,
Pasha

-- 
Pasha


