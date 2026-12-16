Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC458606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zz3clP07
Received: by kanga.kvack.org (Postfix)
	id CCD7B6B00EF; Wed, 16 Dec 2026 10:03:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA5E96B05B1; Wed, 16 Dec 2026 10:03:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBB8E6B05B2; Wed, 16 Dec 2026 10:03:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9ADF86B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:03:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 534511609FE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:45 +0000 (UTC)
X-FDA: 85550165610.11.18E31CD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id A90758001C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zz3clP07;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797433423;
	b=tvc7nrJDKVKnP9aUO2aqG1L6K7AUsq/KMinaoeJMBRShQdH3MK4rL2S5qPfnRvnOgHl34k
	pZ2OOa1HzF00YSYLIlC91gJF1VbUFf7oo57qPX/67Z7kMyxdQ2dlvrusWDXCVtYHJHCAZV
	KgfuQAjNypo0OyV8JgZrLDtsFwHUGlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797433423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zQttNUZ7vCESYDXLByYv01tbmW2gYgu4ESHhTWU7l0M=;
	b=czCTLevrOE/F5M3uqr4pup/LCFxN1HYS66enn3w/lASVz9aEgyiUm/CHFpUhPQuqlQdMCI
	e+Ix0nqmw+ZmNXR5cDTJGpoeAiieFcfhaZ0UtxGzcIJ8s7VDd7CALchuuOmIDQFb3YckuQ
	eOHsFmnl8J6+75vfCn4Wi5a8FTBCvj0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zz3clP07;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AEF1437F9;
	Wed, 16 Dec 2026 15:03:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B501F00936;
	Wed, 16 Dec 2026 15:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433422;
	bh=zQttNUZ7vCESYDXLByYv01tbmW2gYgu4ESHhTWU7l0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zz3clP071NaOQ40A3vixrOqIYxUsZy0g2zdfmOqI9khS72xYUl/BtXcg/ewZgOtMy
	 qog8RlNVGCEQQj9LR4X7HE1ie0fSCc1RY4CVxbYZtAbIScG7xDEAifsGC846j82okf
	 hoLcK2nLkaYJP5G+nOSQ2qzTo/L9Pa//+mJzfLTQ+uxy45FEvoFheuyrip8d/ePyJk
	 jzWprDzgjLKCASkLfGDIJSvNcKocOTNhJeD3DRI7fQVvt6/Ph7LmIG4lwxqx+ZPfKQ
	 J+Ep866xfsge4Jc8XjSrTjt3Yl7/+FcmbOgOde2bGb7Ej4wsiYi9FXcGJaRr6O9vca
	 qetrj36/YG8kA==
Date: Wed, 16 Dec 2026 15:03:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, 
	hannes@cmpxchg.org, akpm@linux-foundation.org, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, 
	rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, 
	apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayKeXJm8JEflohvJ@gremlin>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Stat-Signature: 5y73kyuh4s3xtu6osukrz3dfiio7463g
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A90758001C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797433423-908629
X-HE-Meta: U2FsdGVkX1+JLIJOSA6T+W8Uk05cViXy5m9yhOJ9HWwwJs0m6Ye9Qh8+SgGbMhqw0qWUUDsXr4PKQBAobCYQcKI9UrrYoQWnFmcXOztbGOsGlA4NvEXFWbPlypVjUr3TjCmF+JoVzPqwvbrN4QlefIdk7nBmvaY+8itEPSX/hIXdyHKxVvjctuXQyihHPkhqZ83GZeftwxj4+ZzK5lnppdfA+CCy3NaatrT4ngQB5XNdITpHwiPBfMnxxPTGzcq/cIU7z7XCJXPW8R4IPA2QaNIDYsZ+8DfEkx05/GWrXqHgmtJBsaAdwZbKJlc3aI3w1Gt0NdR1K1gOK9fL4exThG4S3AnFtK0xGU4JNj1HXL1/yEsvGjQj8iNYhf+sZHixxt54uBgZDp7+mGQC5xMkF+lxohsGiHj/O5KTXqhnfQq5i/Tecihw9OsoEY7zUEZ3Y43gNs7Ay/5mbZ37g5K1Ee8NZxgDF+bBZSMpexaNPJcmXdCZX8tOUUnJ7pqfDa/XCAIKRakhHQ+FH/W3YKp6jSTVzE+3EV6YdJ/AD1YBQDo+m66Qv1xDNkGQRLFAMvVI2yrEDHgmicwYXiSnbkkdP00XYOIw5zkb+lsqZBH9jNkq1CyPCRnJrHeXztCeD2YPVR+ER0JSBN+1xZfCf0IrHiIgm3pNDQ/cqXNHSYLiXH2e8H1XTRA6KzT8gtj64hVorE458plhKovy4wiOXeIQod0k11yftW/VSXL1PYa74y49/7JnKz9fSqAy7UGtpsaZVkk/3K7g0DxbKJmcY2lrbEY/faLJkZBmdmjhIb7TPgO4XuzeiwsEADY2KAg8P1+FyYd0myCzw90yatrcTVyNNpVm0lpl5qfrS8yhsfz3mNYVREY1bbVS92c4D52UrXJPRbp8M9CdIbYihoyUlsAC9ORuPnWk2Py6kTj3UCStTqMv4nVvntZzMw5tckZuZoqlAHcKMOUfCOvkipqxoyl
 XbfyCHHQ
 0qYfZWZSwVdvwuaWshvomQy44Fic28sRBiS9eawxya7CRYvpsCV6E5jEtkUCynSNO1nPALFmUpypW0my2QoTi/lrjITzzZx3AzG7TufjfWcOAXgHPbt+rWT9Zc6fY4VI0nlS289GEEftS1cVr8SsTMk7/ZVjJGsI2+MFN4YTqtwc41Z72RKnOwxHuQxsyk0OhwxNXORnbZ0JH8tdOOGmF2tF3KSX1rEaHbez0KC6UUW0yKMjFaHlwCCVdgIHttFLuLLpCtBcwa6EtYAsLwFRKzy/uitrRFKN2j1D//HeO/sUcUDZIruug6n2m4f85gNw86SBSaxai+NqnR9E22vHYIRCF9SYU3csgeLbOjpQWzg+zTZe5qT7+rDXnBso4glQnvE1Y6wp+70jmJYpqDJFAed1GHmfb04duv/bIRPG5j+o6kwQyZSzJvQlTMMWiKaLYhIwfpyC87wLTc5dsL4pQK7gtFTBFylwmHjv25YHYC3Dl1s4xpAGk1y2iZFiBH69sJxgUTr4rUGjsl7/iESSfaDHqW8XWSTaGO/p4/ksvUYPML/cG3UDCSFKNCtwUnJHT4/D0z0fzYISBN2IeMna8I8IPtIBaZB9VIpgh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sigh. NAK. This is annoying.

Firstly, it's -rc7 and the v2 was last sent in July. And it's right before
the holidays.

Secondly, you don't give any numbers or actual use-cases to back anything
up.

Thirdly, I reviewed the v2 and asked for a bunch of things, and you've not
done them. That's just really not how you do upstream, Wandun.

For one you've kept the sysctl that I argued against strongly (...!)

It feels like you've just gone off and reworked this arbitrarily, ignoring
most of the substantive community feedback, and given how limited that time
is that's very annoying.

The fact you talk about PTL locks somehow implying VMA stabilisation
also suggests a worrying lack of understanding here.

And getting Claude to look at this, there's a ton of problems too,
i.e. this version is just broken right now.

As a result, please read
https://docs.kernel.org/process/generated-content.html :

	"If tools permit you to generate a contribution automatically, expect
	 additional scrutiny in proportion to how much of it was generated.

	As with the output of any tooling, the result may be incorrect or
	inappropriate. You are expected to understand and to be able to
	defend everything you submit.

	If you are unable to do so, then do not submit the resulting changes.

	If you do so anyway, maintainers are entitled to reject your series
	without detailed review."

Either way, do please refrain from resending this until next cycle at the
earliest, and then only as an RFC _with feedback addressed properly_.

And ensure you have your own end-to-end understanding of this work, as
above, I am concerned that you do not.

--
Cheers, Lorenzo

